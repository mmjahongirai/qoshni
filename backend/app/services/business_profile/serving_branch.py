"""Which branches a buyer may order from, and which one serves an order.

A business that has not entered any branch keeps taking orders without one,
and a branch without opening hours counts as open: hours are optional.
"""

from __future__ import annotations

import uuid
from collections import defaultdict
from collections.abc import Sequence
from dataclasses import dataclass
from datetime import date, datetime, timedelta
from enum import StrEnum

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models.business_profile import (
    BranchHourException,
    BranchOpeningHours,
    Business,
    BusinessBranch,
)
from app.domain.business_profile import BranchStatus
from app.services.business_profile.opening_state import (
    DayHours,
    branch_zone,
    is_open_at,
    next_opening,
)


@dataclass(frozen=True, slots=True)
class OrderableBranch:
    branch: BusinessBranch
    # None when the branch has no hours set.
    is_open_now: bool | None
    # In the branch's own time zone; None when open or not known.
    next_opening: datetime | None
    # Calendar days from the branch's today to ``next_opening``.
    next_opening_in_days: int | None

    @property
    def accepts_orders(self) -> bool:
        return self.is_open_now is not False


@dataclass(frozen=True, slots=True)
class BuyerBranches:
    """The branches shown to a buyer (inactive ones are left out)."""

    branches: list[OrderableBranch]
    # True when the business has branches, even if all of them are inactive.
    has_any_branch: bool

    @property
    def accepts_orders(self) -> bool:
        if not self.has_any_branch:
            return True
        return any(option.accepts_orders for option in self.branches)


class ServingBranchProblem(StrEnum):
    BRANCH_REQUIRED = "branch_required"
    BRANCH_UNAVAILABLE = "branch_unavailable"
    BRANCH_CLOSED = "branch_closed"


def _day_hours(row: BranchOpeningHours | BranchHourException) -> DayHours:
    return DayHours(row.is_closed, row.opens_at, row.closes_at)


def buyer_branches(session: Session, *, application_id: uuid.UUID, now: datetime) -> BuyerBranches:
    return buyer_branches_of(session, application_ids=[application_id], now=now)[application_id]


def buyer_branches_of(
    session: Session, *, application_ids: Sequence[uuid.UUID], now: datetime
) -> dict[uuid.UUID, BuyerBranches]:
    """The same for several businesses at once, one entry for each."""
    rows = session.execute(
        select(BusinessBranch, Business.application_id)
        .join(Business, Business.id == BusinessBranch.business_id)
        .where(Business.application_id.in_(application_ids))
        .order_by(BusinessBranch.created_at, BusinessBranch.id)
    ).all()
    owners = {branch.id: application_id for branch, application_id in rows}
    shown = [branch for branch, _ in rows if branch.status != BranchStatus.INACTIVE.value]
    ids = [row.id for row in shown]

    weekly: dict[uuid.UUID, dict[int, DayHours]] = defaultdict(dict)
    exceptions: dict[uuid.UUID, dict[date, DayHours]] = defaultdict(dict)
    if ids:
        for hours in session.scalars(
            select(BranchOpeningHours).where(BranchOpeningHours.branch_id.in_(ids))
        ):
            weekly[hours.branch_id][hours.weekday] = _day_hours(hours)
        # Two days back covers every time zone and hours that ran past midnight.
        for day in session.scalars(
            select(BranchHourException).where(
                BranchHourException.branch_id.in_(ids),
                BranchHourException.day >= now.date() - timedelta(days=2),
            )
        ):
            exceptions[day.branch_id][day.day] = _day_hours(day)

    options: dict[uuid.UUID, list[OrderableBranch]] = defaultdict(list)
    for branch in shown:
        schedule = {
            "status": branch.status,
            "weekly": weekly.get(branch.id, {}),
            "exceptions": exceptions.get(branch.id, {}),
            "timezone_name": branch.timezone,
            "at": now,
        }
        open_now = is_open_at(**schedule)
        opening = next_opening(**schedule) if open_now is False else None
        today = now.astimezone(branch_zone(branch.timezone)).date()
        options[owners[branch.id]].append(
            OrderableBranch(
                branch=branch,
                is_open_now=open_now,
                next_opening=opening,
                next_opening_in_days=None if opening is None else (opening.date() - today).days,
            )
        )
    with_branches = set(owners.values())
    return {
        application_id: BuyerBranches(
            branches=options.get(application_id, []),
            has_any_branch=application_id in with_branches,
        )
        for application_id in application_ids
    }


def serving_branch(
    session: Session,
    *,
    application_id: uuid.UUID | None,
    requested_branch_id: uuid.UUID | None,
    now: datetime,
) -> uuid.UUID | None | ServingBranchProblem:
    """The branch that serves a new order, or why the order cannot be taken.

    The buyer has to choose only when the business runs several branches.
    """
    if application_id is None:
        return None if requested_branch_id is None else ServingBranchProblem.BRANCH_UNAVAILABLE
    available = buyer_branches(session, application_id=application_id, now=now)
    if not available.branches:
        if available.has_any_branch or requested_branch_id is not None:
            return ServingBranchProblem.BRANCH_UNAVAILABLE
        return None
    if requested_branch_id is None:
        if len(available.branches) > 1:
            return ServingBranchProblem.BRANCH_REQUIRED
        chosen = available.branches[0]
    else:
        matching = [o for o in available.branches if o.branch.id == requested_branch_id]
        if not matching:
            return ServingBranchProblem.BRANCH_UNAVAILABLE
        chosen = matching[0]
    if not chosen.accepts_orders:
        return ServingBranchProblem.BRANCH_CLOSED
    return chosen.branch.id
