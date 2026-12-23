"""Owner and staff access to businesses, their branches and opening hours.

A ``businesses`` row is created the first time the owner of a verified
application asks for it, so applications verified before this table existed
need no backfill. Its status follows the application: verified means active,
anything else means suspended (read-only).
"""

from __future__ import annotations

import uuid
from collections import defaultdict
from dataclasses import dataclass
from datetime import date, datetime, time, timedelta
from enum import StrEnum

from sqlalchemy import delete, func, or_, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.schemas.business_profile import (
    BranchCreateRequest,
    BranchHoursRequest,
    BranchUpdateRequest,
    BranchView,
    BusinessDetailView,
    BusinessSummaryView,
    HourExceptionView,
    WeeklyHoursView,
)
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import (
    BranchHourException,
    BranchOpeningHours,
    Business,
    BusinessBranch,
)
from app.db.models.business_staff import BusinessStaff
from app.domain.business_profile import (
    BRANCH_HOUR_EXCEPTION_HORIZON_DAYS,
    BUSINESS_BRANCHES_MAX,
    BUSINESS_VISIBLE_VERIFICATION_STATUSES,
    DEFAULT_BRANCH_TIMEZONE,
    BranchStatus,
    BusinessStatus,
    business_status_for,
)
from app.domain.business_staff import BusinessPermission, StaffStatus
from app.services.auth.time_utils import utc_now
from app.services.business_profile.access import BusinessAccess, application_access
from app.services.business_profile.opening_state import DayHours, branch_zone, is_open_at


class BusinessProfileErrorCode(StrEnum):
    BUSINESS_NOT_FOUND = "business_not_found"
    BRANCH_NOT_FOUND = "branch_not_found"
    BUSINESS_NOT_ACTIVE = "business_not_active"
    BRANCH_LIMIT_REACHED = "branch_limit_reached"
    INVALID_EXCEPTION_DAY = "invalid_exception_day"
    PERMISSION_DENIED = "permission_denied"
    STAFF_NOT_FOUND = "staff_not_found"
    STAFF_EXISTS = "staff_exists"
    STAFF_LIMIT_REACHED = "staff_limit_reached"
    STAFF_IS_OWNER = "staff_is_owner"
    INVITATION_NOT_FOUND = "invitation_not_found"
    BRANCH_LOCATION_REQUIRED = "branch_location_required"
    CATALOG_ITEM_NOT_FOUND = "catalog_item_not_found"
    DISCOUNT_NOT_FOUND = "discount_not_found"
    DISCOUNT_LIMIT_REACHED = "discount_limit_reached"
    INVALID_DISCOUNT_DATES = "invalid_discount_dates"


_HTTP_STATUS = {
    BusinessProfileErrorCode.BUSINESS_NOT_FOUND: 404,
    BusinessProfileErrorCode.BRANCH_NOT_FOUND: 404,
    BusinessProfileErrorCode.BUSINESS_NOT_ACTIVE: 409,
    BusinessProfileErrorCode.BRANCH_LIMIT_REACHED: 409,
    BusinessProfileErrorCode.INVALID_EXCEPTION_DAY: 422,
    BusinessProfileErrorCode.PERMISSION_DENIED: 403,
    BusinessProfileErrorCode.STAFF_NOT_FOUND: 404,
    BusinessProfileErrorCode.STAFF_EXISTS: 409,
    BusinessProfileErrorCode.STAFF_LIMIT_REACHED: 409,
    BusinessProfileErrorCode.STAFF_IS_OWNER: 409,
    BusinessProfileErrorCode.INVITATION_NOT_FOUND: 404,
    BusinessProfileErrorCode.BRANCH_LOCATION_REQUIRED: 409,
    BusinessProfileErrorCode.CATALOG_ITEM_NOT_FOUND: 404,
    BusinessProfileErrorCode.DISCOUNT_NOT_FOUND: 404,
    BusinessProfileErrorCode.DISCOUNT_LIMIT_REACHED: 409,
    BusinessProfileErrorCode.INVALID_DISCOUNT_DATES: 422,
}


@dataclass(frozen=True, slots=True)
class BusinessProfileError:
    code: BusinessProfileErrorCode
    message: str

    @property
    def http_status(self) -> int:
        return _HTTP_STATUS[self.code]


def _not_found() -> BusinessProfileError:
    # Same answer for "does not exist" and "not yours", so ids reveal nothing.
    return BusinessProfileError(BusinessProfileErrorCode.BUSINESS_NOT_FOUND, "Business not found.")


def _display_name(application: BusinessOnboardingApplication) -> str:
    for candidate in (application.trade_display_name, application.legal_business_name):
        if candidate and candidate.strip():
            return candidate.strip()
    return "Business"


def _sync_from_application(business: Business, application: BusinessOnboardingApplication) -> None:
    status = business_status_for(application.verification_status).value
    if business.status != status:
        business.status = status
    if business.category != application.service_category:
        business.category = application.service_category


def _ensure_business(session: Session, application: BusinessOnboardingApplication) -> Business:
    business = session.scalar(select(Business).where(Business.application_id == application.id))
    if business is None:
        candidate = Business(
            application_id=application.id,
            display_name=_display_name(application),
            category=application.service_category,
            status=business_status_for(application.verification_status).value,
        )
        try:
            with session.begin_nested():
                session.add(candidate)
                session.flush()
            return candidate
        except IntegrityError:
            # Another request created it first.
            business = session.scalar(
                select(Business).where(Business.application_id == application.id)
            )
            if business is None:
                raise
    _sync_from_application(business, application)
    return business


def _branch_counts(session: Session, business_ids: list[uuid.UUID]) -> dict[uuid.UUID, int]:
    if not business_ids:
        return {}
    rows = session.execute(
        select(BusinessBranch.business_id, func.count())
        .where(BusinessBranch.business_id.in_(business_ids))
        .group_by(BusinessBranch.business_id)
    ).all()
    return {business_id: count for business_id, count in rows}


def _summary(
    business: Business, access: BusinessAccess, branch_count: int
) -> BusinessSummaryView:
    return BusinessSummaryView(
        business_id=business.id,
        application_id=business.application_id,
        display_name=business.display_name,
        category=business.category,
        status=BusinessStatus(business.status),
        branch_count=branch_count,
        role=access.role,
    )


def list_my_businesses(session: Session, *, actor_user_id: uuid.UUID) -> list[BusinessSummaryView]:
    staffed = (
        select(Business.application_id)
        .join(BusinessStaff, BusinessStaff.business_id == Business.id)
        .where(
            BusinessStaff.user_id == actor_user_id,
            BusinessStaff.status == StaffStatus.ACTIVE.value,
        )
    )
    applications = session.scalars(
        select(BusinessOnboardingApplication)
        .where(
            or_(
                BusinessOnboardingApplication.owner_user_id == actor_user_id,
                BusinessOnboardingApplication.id.in_(staffed),
            ),
            BusinessOnboardingApplication.verification_status.in_(
                BUSINESS_VISIBLE_VERIFICATION_STATUSES
            ),
        )
        .order_by(BusinessOnboardingApplication.created_at, BusinessOnboardingApplication.id)
    ).all()
    businesses = [_ensure_business(session, application) for application in applications]
    counts = _branch_counts(session, [business.id for business in businesses])
    summaries: list[BusinessSummaryView] = []
    for business in businesses:
        access = application_access(
            session, user_id=actor_user_id, application_id=business.application_id
        )
        if access is None:
            continue
        count = counts.get(business.id, 0)
        if access.branch_ids is not None:
            count = len(access.branch_ids)
        summaries.append(_summary(business, access, count))
    return summaries


def accessible_business(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    permission: BusinessPermission = BusinessPermission.VIEW,
    for_update: bool = False,
) -> tuple[Business, BusinessAccess] | BusinessProfileError:
    """The business and the caller's access. Outsiders get "not found"."""
    query = (
        select(Business, BusinessOnboardingApplication)
        .join(
            BusinessOnboardingApplication,
            BusinessOnboardingApplication.id == Business.application_id,
        )
        .where(Business.id == business_id)
    )
    if for_update:
        query = query.with_for_update(of=Business)
    row = session.execute(query).first()
    if row is None:
        return _not_found()
    business, application = row
    access = application_access(session, user_id=actor_user_id, application_id=application.id)
    if access is None:
        return _not_found()
    if not access.can(permission):
        return BusinessProfileError(
            BusinessProfileErrorCode.PERMISSION_DENIED, "Your role does not allow this."
        )
    _sync_from_application(business, application)
    return business, access


def active_business(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    permission: BusinessPermission,
) -> tuple[Business, BusinessAccess] | BusinessProfileError:
    """Like :func:`accessible_business`, locked for a change and not suspended."""
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=permission,
        for_update=True,
    )
    if isinstance(found, BusinessProfileError):
        return found
    business, access = found
    if business.status != BusinessStatus.ACTIVE.value:
        return BusinessProfileError(
            BusinessProfileErrorCode.BUSINESS_NOT_ACTIVE,
            "The business is suspended; it cannot be changed.",
        )
    return business, access


def _hhmm(value: time | None) -> str | None:
    return None if value is None else value.strftime("%H:%M")


def _parse_hhmm(value: str | None) -> time | None:
    if value is None:
        return None
    hours, minutes = value.split(":")
    return time(int(hours), int(minutes))


def _local_today(timezone_name: str, now: datetime) -> date:
    return now.astimezone(branch_zone(timezone_name)).date()


def _branch_views(
    session: Session, branches: list[BusinessBranch], *, now: datetime
) -> list[BranchView]:
    ids = [branch.id for branch in branches]
    weekly: dict[uuid.UUID, list[BranchOpeningHours]] = defaultdict(list)
    exceptions: dict[uuid.UUID, list[BranchHourException]] = defaultdict(list)
    if ids:
        for row in session.scalars(
            select(BranchOpeningHours)
            .where(BranchOpeningHours.branch_id.in_(ids))
            .order_by(BranchOpeningHours.weekday)
        ):
            weekly[row.branch_id].append(row)
        for row in session.scalars(
            select(BranchHourException)
            .where(BranchHourException.branch_id.in_(ids))
            .order_by(BranchHourException.day)
        ):
            exceptions[row.branch_id].append(row)

    views: list[BranchView] = []
    for branch in branches:
        today = _local_today(branch.timezone, now)
        week = weekly.get(branch.id, [])
        # Yesterday still matters for hours that ran past midnight.
        days = [row for row in exceptions.get(branch.id, []) if row.day >= today - timedelta(days=1)]
        open_now = is_open_at(
            status=branch.status,
            weekly={
                row.weekday: DayHours(row.is_closed, row.opens_at, row.closes_at) for row in week
            },
            exceptions={row.day: DayHours(row.is_closed, row.opens_at, row.closes_at) for row in days},
            timezone_name=branch.timezone,
            at=now,
        )
        views.append(
            BranchView(
                branch_id=branch.id,
                business_id=branch.business_id,
                name=branch.name,
                city=branch.city,
                address_text=branch.address_text,
                landmark=branch.landmark,
                phone=branch.phone,
                latitude=branch.latitude,
                longitude=branch.longitude,
                status=BranchStatus(branch.status),
                timezone=branch.timezone,
                is_open_now=open_now,
                weekly_hours=[
                    WeeklyHoursView(
                        weekday=row.weekday,
                        is_closed=row.is_closed,
                        opens_at=_hhmm(row.opens_at),
                        closes_at=_hhmm(row.closes_at),
                    )
                    for row in week
                ],
                hour_exceptions=[
                    HourExceptionView(
                        day=row.day,
                        is_closed=row.is_closed,
                        opens_at=_hhmm(row.opens_at),
                        closes_at=_hhmm(row.closes_at),
                        note=row.note,
                    )
                    for row in days
                    if row.day >= today
                ],
                created_at=branch.created_at,
                updated_at=branch.updated_at,
            )
        )
    return views


def _branches_of(
    session: Session, business_id: uuid.UUID, access: BusinessAccess
) -> list[BusinessBranch]:
    branches = session.scalars(
        select(BusinessBranch)
        .where(BusinessBranch.business_id == business_id)
        .order_by(BusinessBranch.created_at, BusinessBranch.id)
    )
    return [branch for branch in branches if access.covers_branch(branch.id)]


def get_business(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> BusinessDetailView | BusinessProfileError:
    found = accessible_business(session, actor_user_id=actor_user_id, business_id=business_id)
    if isinstance(found, BusinessProfileError):
        return found
    business, access = found
    branches = _branch_views(session, _branches_of(session, business.id, access), now=utc_now())
    return BusinessDetailView(
        **_summary(business, access, len(branches)).model_dump(),
        branches=branches,
    )


def list_branches(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> list[BranchView] | BusinessProfileError:
    found = accessible_business(session, actor_user_id=actor_user_id, business_id=business_id)
    if isinstance(found, BusinessProfileError):
        return found
    business, access = found
    return _branch_views(session, _branches_of(session, business.id, access), now=utc_now())


def create_branch(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    request: BranchCreateRequest,
) -> BranchView | BusinessProfileError:
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.BRANCH_CREATE,
    )
    if isinstance(found, BusinessProfileError):
        return found
    business, _ = found
    count = session.scalar(
        select(func.count()).select_from(BusinessBranch).where(
            BusinessBranch.business_id == business.id
        )
    )
    if (count or 0) >= BUSINESS_BRANCHES_MAX:
        return BusinessProfileError(
            BusinessProfileErrorCode.BRANCH_LIMIT_REACHED,
            f"A business can have at most {BUSINESS_BRANCHES_MAX} branches.",
        )
    branch = BusinessBranch(
        business_id=business.id,
        name=request.name,
        city=request.city,
        address_text=request.address_text,
        landmark=request.landmark,
        phone=request.phone,
        latitude=request.latitude,
        longitude=request.longitude,
        status=request.status.value,
        timezone=DEFAULT_BRANCH_TIMEZONE,
    )
    session.add(branch)
    session.flush()
    session.refresh(branch)
    return _branch_views(session, [branch], now=utc_now())[0]


def _covered_branch(
    session: Session, *, business: Business, access: BusinessAccess, branch_id: uuid.UUID
) -> BusinessBranch | BusinessProfileError:
    branch = session.scalar(
        select(BusinessBranch).where(
            BusinessBranch.id == branch_id, BusinessBranch.business_id == business.id
        )
    )
    if branch is None or not access.covers_branch(branch.id):
        return BusinessProfileError(BusinessProfileErrorCode.BRANCH_NOT_FOUND, "Branch not found.")
    return branch


def update_branch(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    branch_id: uuid.UUID,
    request: BranchUpdateRequest,
) -> BranchView | BusinessProfileError:
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.BRANCH_EDIT,
    )
    if isinstance(found, BusinessProfileError):
        return found
    business, access = found
    branch = _covered_branch(
        session, business=business, access=access, branch_id=branch_id
    )
    if isinstance(branch, BusinessProfileError):
        return branch
    changes = request.model_dump(include=request.model_fields_set)
    if "status" in changes:
        changes["status"] = changes["status"].value
    for field, value in changes.items():
        setattr(branch, field, value)
    if changes:
        branch.updated_at = utc_now()
    session.flush()
    session.refresh(branch)
    return _branch_views(session, [branch], now=utc_now())[0]


def replace_hours(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    branch_id: uuid.UUID,
    request: BranchHoursRequest,
) -> BranchView | BusinessProfileError:
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.BRANCH_EDIT,
    )
    if isinstance(found, BusinessProfileError):
        return found
    business, access = found
    branch = _covered_branch(
        session, business=business, access=access, branch_id=branch_id
    )
    if isinstance(branch, BusinessProfileError):
        return branch

    now = utc_now()
    today = _local_today(branch.timezone, now)
    horizon = today + timedelta(days=BRANCH_HOUR_EXCEPTION_HORIZON_DAYS)
    for item in request.exceptions:
        if item.day < today or item.day > horizon:
            return BusinessProfileError(
                BusinessProfileErrorCode.INVALID_EXCEPTION_DAY,
                "Exception days must be between today and one year ahead.",
            )

    session.execute(delete(BranchOpeningHours).where(BranchOpeningHours.branch_id == branch.id))
    session.execute(delete(BranchHourException).where(BranchHourException.branch_id == branch.id))
    session.add_all(
        BranchOpeningHours(
            branch_id=branch.id,
            weekday=day.weekday,
            is_closed=day.is_closed,
            opens_at=_parse_hhmm(day.opens_at),
            closes_at=_parse_hhmm(day.closes_at),
        )
        for day in request.weekly
    )
    session.add_all(
        BranchHourException(
            branch_id=branch.id,
            day=item.day,
            is_closed=item.is_closed,
            opens_at=_parse_hhmm(item.opens_at),
            closes_at=_parse_hhmm(item.closes_at),
            note=item.note,
        )
        for item in request.exceptions
    )
    branch.updated_at = now
    session.flush()
    session.refresh(branch)
    return _branch_views(session, [branch], now=now)[0]
