"""Request and response bodies for businesses, branches and opening hours."""

from __future__ import annotations

import re
import uuid
from datetime import date, datetime

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

from app.domain.business_profile import (
    BRANCH_ADDRESS_MAX_LENGTH,
    BRANCH_CITY_MAX_LENGTH,
    BRANCH_HOUR_EXCEPTIONS_MAX,
    BRANCH_HOUR_NOTE_MAX_LENGTH,
    BRANCH_LANDMARK_MAX_LENGTH,
    BRANCH_NAME_MAX_LENGTH,
    BRANCH_PHONE_PATTERN,
    HOUR_MINUTE_PATTERN,
    BranchStatus,
    BusinessStatus,
)
from app.domain.business_staff import BusinessRole

_PHONE_SEPARATORS = re.compile(r"[\s\-()]")
_PHONE = re.compile(BRANCH_PHONE_PATTERN)


class BusinessProfileErrorResponse(BaseModel):
    code: str
    message: str


def _clean_text(value: str | None) -> str | None:
    if value is None:
        return None
    return value.strip()


def _clean_phone(value: str | None) -> str | None:
    if value is None:
        return None
    compact = _PHONE_SEPARATORS.sub("", value)
    if compact == "":
        return None
    if not _PHONE.match(compact):
        raise ValueError("phone must be an Uzbek number like +998901234567")
    return compact


class _DayHoursBody(BaseModel):
    model_config = ConfigDict(extra="forbid")

    is_closed: bool
    opens_at: str | None = Field(default=None, pattern=HOUR_MINUTE_PATTERN)
    closes_at: str | None = Field(default=None, pattern=HOUR_MINUTE_PATTERN)

    @model_validator(mode="after")
    def _shape(self) -> "_DayHoursBody":
        if self.is_closed:
            if self.opens_at is not None or self.closes_at is not None:
                raise ValueError("a closed day has no opening or closing time")
        else:
            if self.opens_at is None or self.closes_at is None:
                raise ValueError("an open day needs both opens_at and closes_at")
            if self.opens_at == self.closes_at:
                raise ValueError("opens_at and closes_at must differ")
        return self


class WeeklyHoursBody(_DayHoursBody):
    weekday: int = Field(ge=1, le=7)


class HourExceptionBody(_DayHoursBody):
    day: date
    note: str | None = Field(default=None, max_length=BRANCH_HOUR_NOTE_MAX_LENGTH)

    @field_validator("note")
    @classmethod
    def _clean_note(cls, value: str | None) -> str | None:
        return _clean_text(value) or None


class BranchHoursRequest(BaseModel):
    """Replaces all weekly hours and all exception days of one branch."""

    model_config = ConfigDict(extra="forbid")

    weekly: list[WeeklyHoursBody] = Field(min_length=7, max_length=7)
    exceptions: list[HourExceptionBody] = Field(
        default_factory=list, max_length=BRANCH_HOUR_EXCEPTIONS_MAX
    )

    @model_validator(mode="after")
    def _unique_days(self) -> "BranchHoursRequest":
        if sorted(day.weekday for day in self.weekly) != list(range(1, 8)):
            raise ValueError("weekly must list each weekday 1..7 exactly once")
        days = [item.day for item in self.exceptions]
        if len(days) != len(set(days)):
            raise ValueError("each exception day may appear only once")
        return self


class BranchCreateRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    name: str = Field(min_length=1, max_length=BRANCH_NAME_MAX_LENGTH)
    city: str = Field(min_length=1, max_length=BRANCH_CITY_MAX_LENGTH)
    address_text: str = Field(min_length=1, max_length=BRANCH_ADDRESS_MAX_LENGTH)
    landmark: str | None = Field(default=None, max_length=BRANCH_LANDMARK_MAX_LENGTH)
    phone: str | None = Field(default=None, max_length=32)
    latitude: float | None = Field(default=None, ge=-90, le=90)
    longitude: float | None = Field(default=None, ge=-180, le=180)
    status: BranchStatus = BranchStatus.ACTIVE

    @field_validator("name", "city", "address_text")
    @classmethod
    def _required_text(cls, value: str) -> str:
        cleaned = value.strip()
        if not cleaned:
            raise ValueError("must not be blank")
        return cleaned

    @field_validator("landmark")
    @classmethod
    def _optional_text(cls, value: str | None) -> str | None:
        return _clean_text(value) or None

    @field_validator("phone")
    @classmethod
    def _phone(cls, value: str | None) -> str | None:
        return _clean_phone(value)

    @model_validator(mode="after")
    def _paired_coordinates(self) -> "BranchCreateRequest":
        if (self.latitude is None) != (self.longitude is None):
            raise ValueError("latitude and longitude go together")
        return self


class BranchUpdateRequest(BaseModel):
    """Only the fields sent are changed; send ``null`` to clear an optional field."""

    model_config = ConfigDict(extra="forbid")

    name: str | None = Field(default=None, min_length=1, max_length=BRANCH_NAME_MAX_LENGTH)
    city: str | None = Field(default=None, min_length=1, max_length=BRANCH_CITY_MAX_LENGTH)
    address_text: str | None = Field(
        default=None, min_length=1, max_length=BRANCH_ADDRESS_MAX_LENGTH
    )
    landmark: str | None = Field(default=None, max_length=BRANCH_LANDMARK_MAX_LENGTH)
    phone: str | None = Field(default=None, max_length=32)
    latitude: float | None = Field(default=None, ge=-90, le=90)
    longitude: float | None = Field(default=None, ge=-180, le=180)
    status: BranchStatus | None = None

    @field_validator("name", "city", "address_text")
    @classmethod
    def _required_text(cls, value: str | None) -> str | None:
        if value is None:
            raise ValueError("must not be null")
        cleaned = value.strip()
        if not cleaned:
            raise ValueError("must not be blank")
        return cleaned

    @field_validator("landmark")
    @classmethod
    def _optional_text(cls, value: str | None) -> str | None:
        return _clean_text(value) or None

    @field_validator("phone")
    @classmethod
    def _phone(cls, value: str | None) -> str | None:
        return _clean_phone(value)

    @field_validator("status")
    @classmethod
    def _status_not_null(cls, value: BranchStatus | None) -> BranchStatus:
        if value is None:
            raise ValueError("must not be null")
        return value

    @model_validator(mode="after")
    def _paired_coordinates(self) -> "BranchUpdateRequest":
        sent = self.model_fields_set
        if ("latitude" in sent) != ("longitude" in sent):
            raise ValueError("latitude and longitude go together")
        if (self.latitude is None) != (self.longitude is None):
            raise ValueError("latitude and longitude go together")
        return self


class WeeklyHoursView(BaseModel):
    weekday: int
    is_closed: bool
    opens_at: str | None
    closes_at: str | None


class HourExceptionView(BaseModel):
    day: date
    is_closed: bool
    opens_at: str | None
    closes_at: str | None
    note: str | None


class BranchView(BaseModel):
    branch_id: uuid.UUID
    business_id: uuid.UUID
    name: str
    city: str
    address_text: str
    landmark: str | None
    phone: str | None
    latitude: float | None
    longitude: float | None
    status: BranchStatus
    timezone: str
    # null until weekly hours are set.
    is_open_now: bool | None
    weekly_hours: list[WeeklyHoursView]
    hour_exceptions: list[HourExceptionView]
    created_at: datetime
    updated_at: datetime


class BranchListResponse(BaseModel):
    branches: list[BranchView]


class BusinessSummaryView(BaseModel):
    business_id: uuid.UUID
    application_id: uuid.UUID
    display_name: str
    category: str | None
    status: BusinessStatus
    # For staff limited to some branches, only those are counted.
    branch_count: int
    # The caller's role in this business.
    role: BusinessRole


class MyBusinessesResponse(BaseModel):
    businesses: list[BusinessSummaryView]


class BusinessDetailView(BusinessSummaryView):
    branches: list[BranchView]
