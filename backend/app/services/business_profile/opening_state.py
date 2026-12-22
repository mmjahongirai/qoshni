"""Whether a branch is open at a given moment, from its weekly hours and exception days."""

from __future__ import annotations

from collections.abc import Mapping
from dataclasses import dataclass
from datetime import date, datetime, time, timedelta, timezone, tzinfo
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

from app.domain.business_profile import (
    DEFAULT_BRANCH_TIMEZONE,
    DEFAULT_BRANCH_UTC_OFFSET_HOURS,
    BranchStatus,
)


@dataclass(frozen=True, slots=True)
class DayHours:
    """One day's hours. ``closes_at <= opens_at`` means it runs past midnight."""

    is_closed: bool
    opens_at: time | None = None
    closes_at: time | None = None

    @property
    def runs_past_midnight(self) -> bool:
        return (
            not self.is_closed
            and self.opens_at is not None
            and self.closes_at is not None
            and self.closes_at <= self.opens_at
        )


def branch_zone(name: str) -> tzinfo:
    """The branch's time zone; Uzbekistan is UTC+5 if tz data is missing."""
    try:
        return ZoneInfo(name)
    except (ZoneInfoNotFoundError, ValueError):
        if name == DEFAULT_BRANCH_TIMEZONE:
            return timezone(timedelta(hours=DEFAULT_BRANCH_UTC_OFFSET_HOURS))
        raise


def _hours_for(
    day: date,
    weekly: Mapping[int, DayHours],
    exceptions: Mapping[date, DayHours],
) -> DayHours | None:
    if day in exceptions:
        return exceptions[day]
    return weekly.get(day.isoweekday())


def is_open_at(
    *,
    status: str,
    weekly: Mapping[int, DayHours],
    exceptions: Mapping[date, DayHours],
    timezone_name: str,
    at: datetime,
) -> bool | None:
    """``True``/``False`` when known; ``None`` when the branch has no hours set.

    A branch that is not ``active`` is always closed. Hours that run past
    midnight keep the branch open into the next morning.
    """
    if status != BranchStatus.ACTIVE.value:
        return False
    if not weekly and not exceptions:
        return None

    local = at.astimezone(branch_zone(timezone_name))
    today = local.date()
    now = local.time().replace(tzinfo=None)

    yesterday = _hours_for(today - timedelta(days=1), weekly, exceptions)
    if yesterday is not None and yesterday.runs_past_midnight:
        assert yesterday.closes_at is not None
        if now < yesterday.closes_at:
            return True

    hours = _hours_for(today, weekly, exceptions)
    if hours is None or hours.is_closed:
        return False
    assert hours.opens_at is not None and hours.closes_at is not None
    if hours.runs_past_midnight:
        return now >= hours.opens_at
    return hours.opens_at <= now < hours.closes_at


# Regular hours repeat weekly; the rest covers a long run of closed exception days.
NEXT_OPENING_HORIZON_DAYS = 60


def next_opening(
    *,
    status: str,
    weekly: Mapping[int, DayHours],
    exceptions: Mapping[date, DayHours],
    timezone_name: str,
    at: datetime,
) -> datetime | None:
    """The next opening after ``at`` in the branch's time zone.

    ``None`` when it is not known: the branch is not ``active`` (the owner
    reopens it by hand) or no opening is planned within the horizon.
    """
    if status != BranchStatus.ACTIVE.value:
        return None
    zone = branch_zone(timezone_name)
    local = at.astimezone(zone)
    for offset in range(NEXT_OPENING_HORIZON_DAYS + 1):
        day = local.date() + timedelta(days=offset)
        hours = _hours_for(day, weekly, exceptions)
        if hours is None or hours.is_closed or hours.opens_at is None:
            continue
        opening = datetime.combine(day, hours.opens_at, tzinfo=zone)
        if opening > local:
            return opening
    return None
