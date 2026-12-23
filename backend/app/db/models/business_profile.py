"""Businesses, their branches and branch opening hours."""

from __future__ import annotations

import uuid
from datetime import date, datetime, time
from enum import StrEnum

from sqlalchemy import (
    Boolean,
    CheckConstraint,
    Date,
    DateTime,
    Float,
    ForeignKey,
    Integer,
    String,
    Time,
    UniqueConstraint,
    Uuid,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.branch_coordinates import (
    MAX_LATITUDE,
    MAX_LONGITUDE,
    MIN_LATITUDE,
    MIN_LONGITUDE,
)
from app.domain.business_profile import (
    BRANCH_ADDRESS_MAX_LENGTH,
    BRANCH_CITY_MAX_LENGTH,
    BRANCH_HOUR_NOTE_MAX_LENGTH,
    BRANCH_LANDMARK_MAX_LENGTH,
    BRANCH_NAME_MAX_LENGTH,
    BRANCH_PHONE_MAX_LENGTH,
    BUSINESS_DISPLAY_NAME_MAX_LENGTH,
    DEFAULT_BRANCH_TIMEZONE,
    BranchStatus,
    BusinessStatus,
)
from app.domain.trade_rules import TRADE_AMOUNT_MAX_MINOR


def _in_values(column: str, enum_type: type[StrEnum]) -> str:
    values = ", ".join(f"'{member.value}'" for member in enum_type)
    return f"{column} IN ({values})"


# A day is either closed, or open with both times set.
_HOURS_SHAPE = (
    "(is_closed AND opens_at IS NULL AND closes_at IS NULL) OR "
    "(NOT is_closed AND opens_at IS NOT NULL AND closes_at IS NOT NULL AND opens_at != closes_at)"
)


class Business(Base):
    """The operating business behind one verified onboarding application."""

    __tablename__ = "businesses"
    __table_args__ = (
        CheckConstraint(_in_values("status", BusinessStatus), name="business_status_valid"),
        CheckConstraint("length(trim(display_name)) > 0", name="business_display_name_not_blank"),
        UniqueConstraint("application_id", name="uq_businesses_application_id"),
        CheckConstraint(
            "min_order_minor IS NULL OR "
            f"(min_order_minor >= 1 AND min_order_minor <= {TRADE_AMOUNT_MAX_MINOR})",
            name="business_min_order_bounds",
        ),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    application_id: Mapped[uuid.UUID] = mapped_column(
        Uuid,
        ForeignKey("business_onboarding_applications.id", ondelete="CASCADE"),
        nullable=False,
    )
    display_name: Mapped[str] = mapped_column(
        String(BUSINESS_DISPLAY_NAME_MAX_LENGTH), nullable=False
    )
    category: Mapped[str | None] = mapped_column(String(32), nullable=True)
    status: Mapped[str] = mapped_column(String(16), nullable=False)
    logo_ref: Mapped[str | None] = mapped_column(String(512), nullable=True)
    # Smallest order, before discounts; null means no minimum.
    min_order_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
    )


class BusinessBranch(Base):
    """A place the business serves customers from."""

    __tablename__ = "business_branches"
    __table_args__ = (
        CheckConstraint(_in_values("status", BranchStatus), name="business_branch_status_valid"),
        CheckConstraint("length(trim(name)) > 0", name="business_branch_name_not_blank"),
        CheckConstraint("length(trim(city)) > 0", name="business_branch_city_not_blank"),
        CheckConstraint(
            "length(trim(address_text)) > 0", name="business_branch_address_not_blank"
        ),
        CheckConstraint(
            "(latitude IS NULL) = (longitude IS NULL)",
            name="business_branch_coordinates_paired",
        ),
        CheckConstraint(
            f"latitude IS NULL OR (latitude >= {MIN_LATITUDE} AND latitude <= {MAX_LATITUDE})",
            name="business_branch_latitude_valid",
        ),
        CheckConstraint(
            f"longitude IS NULL OR (longitude >= {MIN_LONGITUDE} AND longitude <= {MAX_LONGITUDE})",
            name="business_branch_longitude_valid",
        ),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    business_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("businesses.id", ondelete="CASCADE"), nullable=False, index=True
    )
    name: Mapped[str] = mapped_column(String(BRANCH_NAME_MAX_LENGTH), nullable=False)
    city: Mapped[str] = mapped_column(String(BRANCH_CITY_MAX_LENGTH), nullable=False)
    address_text: Mapped[str] = mapped_column(String(BRANCH_ADDRESS_MAX_LENGTH), nullable=False)
    landmark: Mapped[str | None] = mapped_column(String(BRANCH_LANDMARK_MAX_LENGTH), nullable=True)
    latitude: Mapped[float | None] = mapped_column(Float, nullable=True)
    longitude: Mapped[float | None] = mapped_column(Float, nullable=True)
    phone: Mapped[str | None] = mapped_column(String(BRANCH_PHONE_MAX_LENGTH), nullable=True)
    status: Mapped[str] = mapped_column(String(24), nullable=False)
    timezone: Mapped[str] = mapped_column(
        String(64), nullable=False, default=DEFAULT_BRANCH_TIMEZONE
    )
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
    )


class BranchOpeningHours(Base):
    """Regular hours for one weekday (1 = Monday ... 7 = Sunday).

    ``closes_at`` earlier than ``opens_at`` means the branch closes after
    midnight.
    """

    __tablename__ = "branch_opening_hours"
    __table_args__ = (
        CheckConstraint("weekday >= 1 AND weekday <= 7", name="branch_opening_weekday_valid"),
        CheckConstraint(_HOURS_SHAPE, name="branch_opening_hours_shape"),
    )

    branch_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("business_branches.id", ondelete="CASCADE"), primary_key=True
    )
    weekday: Mapped[int] = mapped_column(Integer, primary_key=True)
    opens_at: Mapped[time | None] = mapped_column(Time, nullable=True)
    closes_at: Mapped[time | None] = mapped_column(Time, nullable=True)
    is_closed: Mapped[bool] = mapped_column(Boolean, nullable=False)


class BranchHourException(Base):
    """Hours for one calendar day that override the weekly hours."""

    __tablename__ = "branch_hour_exceptions"
    __table_args__ = (
        CheckConstraint(_HOURS_SHAPE, name="branch_hour_exception_shape"),
        UniqueConstraint("branch_id", "day", name="uq_branch_hour_exceptions_branch_id_day"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    branch_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("business_branches.id", ondelete="CASCADE"), nullable=False
    )
    day: Mapped[date] = mapped_column(Date, nullable=False)
    opens_at: Mapped[time | None] = mapped_column(Time, nullable=True)
    closes_at: Mapped[time | None] = mapped_column(Time, nullable=True)
    is_closed: Mapped[bool] = mapped_column(Boolean, nullable=False)
    note: Mapped[str | None] = mapped_column(String(BRANCH_HOUR_NOTE_MAX_LENGTH), nullable=True)
