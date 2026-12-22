"""People who work for a business, and the branches they are limited to."""

from __future__ import annotations

import uuid
from datetime import datetime
from enum import StrEnum

from sqlalchemy import (
    Boolean,
    CheckConstraint,
    DateTime,
    ForeignKey,
    String,
    UniqueConstraint,
    Uuid,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.business_staff import StaffRole, StaffStatus


def _in_values(column: str, enum_type: type[StrEnum]) -> str:
    values = ", ".join(f"'{member.value}'" for member in enum_type)
    return f"{column} IN ({values})"


class BusinessStaff(Base):
    """One person per phone number and business.

    ``user_id`` is set when the invitation is accepted. ``all_branches`` is
    explicit so that an empty branch list never means "everything".
    """

    __tablename__ = "business_staff"
    __table_args__ = (
        CheckConstraint(_in_values("role", StaffRole), name="business_staff_role_valid"),
        CheckConstraint(_in_values("status", StaffStatus), name="business_staff_status_valid"),
        CheckConstraint(
            "status != 'active' OR user_id IS NOT NULL", name="business_staff_active_has_user"
        ),
        UniqueConstraint(
            "business_id", "phone_e164", name="uq_business_staff_business_id_phone_e164"
        ),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    business_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("businesses.id", ondelete="CASCADE"), nullable=False
    )
    phone_e164: Mapped[str] = mapped_column(String(16), nullable=False, index=True)
    user_id: Mapped[uuid.UUID | None] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=True, index=True
    )
    role: Mapped[str] = mapped_column(String(16), nullable=False)
    all_branches: Mapped[bool] = mapped_column(Boolean, nullable=False)
    status: Mapped[str] = mapped_column(String(16), nullable=False)
    invited_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    joined_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    removed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
    )


class BusinessStaffBranch(Base):
    """A branch a staff member may work with when ``all_branches`` is false."""

    __tablename__ = "business_staff_branches"

    staff_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("business_staff.id", ondelete="CASCADE"), primary_key=True
    )
    branch_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("business_branches.id", ondelete="CASCADE"), primary_key=True
    )
