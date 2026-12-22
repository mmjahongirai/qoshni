"""Open/closed decisions from weekly hours, exception days and branch status."""

from datetime import UTC, date, datetime, time

from app.services.business_profile.opening_state import DayHours, is_open_at

_ZONE = "Asia/Tashkent"  # UTC+5
# 2027-01-04 is a Monday.
_MONDAY = date(2027, 1, 4)


def _at_local(day: date, hour: int, minute: int = 0) -> datetime:
    """Tashkent wall-clock time expressed in UTC."""
    local_hour = hour - 5
    if local_hour >= 0:
        return datetime(day.year, day.month, day.day, local_hour, minute, tzinfo=UTC)
    previous = date.fromordinal(day.toordinal() - 1)
    return datetime(previous.year, previous.month, previous.day, local_hour + 24, minute, tzinfo=UTC)


def _weekdays(hours: DayHours) -> dict[int, DayHours]:
    return {weekday: hours for weekday in range(1, 8)}


_NINE_TO_SIX = DayHours(False, time(9), time(18))


def _open(at: datetime, *, weekly=None, exceptions=None, status: str = "active"):
    return is_open_at(
        status=status,
        weekly=weekly if weekly is not None else _weekdays(_NINE_TO_SIX),
        exceptions=exceptions or {},
        timezone_name=_ZONE,
        at=at,
    )


def test_open_inside_hours_in_branch_local_time() -> None:
    assert _open(_at_local(_MONDAY, 9, 30)) is True
    # 08:30 in Tashkent is 03:30 UTC: still closed.
    assert _open(_at_local(_MONDAY, 8, 30)) is False


def test_closing_minute_is_closed() -> None:
    assert _open(_at_local(_MONDAY, 17, 59)) is True
    assert _open(_at_local(_MONDAY, 18, 0)) is False


def test_closed_weekday() -> None:
    weekly = _weekdays(_NINE_TO_SIX) | {1: DayHours(True)}
    assert _open(_at_local(_MONDAY, 12), weekly=weekly) is False


def test_hours_past_midnight_carry_into_next_morning() -> None:
    late = DayHours(False, time(18), time(2))
    weekly = {1: late, 2: DayHours(True)}
    tuesday = date(2027, 1, 5)
    assert _open(_at_local(_MONDAY, 23), weekly=weekly) is True
    assert _open(_at_local(tuesday, 1, 30), weekly=weekly) is True
    assert _open(_at_local(tuesday, 2, 0), weekly=weekly) is False
    assert _open(_at_local(_MONDAY, 17), weekly=weekly) is False


def test_exception_day_overrides_weekly_hours() -> None:
    closed = {_MONDAY: DayHours(True)}
    assert _open(_at_local(_MONDAY, 12), exceptions=closed) is False
    short = {_MONDAY: DayHours(False, time(10), time(13))}
    assert _open(_at_local(_MONDAY, 12), exceptions=short) is True
    assert _open(_at_local(_MONDAY, 14), exceptions=short) is False


def test_branch_not_active_is_always_closed() -> None:
    assert _open(_at_local(_MONDAY, 12), status="temporarily_closed") is False
    assert _open(_at_local(_MONDAY, 12), status="inactive") is False


def test_unknown_without_any_hours() -> None:
    assert _open(_at_local(_MONDAY, 12), weekly={}) is None
