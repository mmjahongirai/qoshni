"""Reviews of received orders, reports, and what moderators did about them."""

from __future__ import annotations

import uuid
from datetime import datetime
from enum import StrEnum
from typing import Any

from sqlalchemy import (
    JSON,
    CheckConstraint,
    DateTime,
    ForeignKey,
    Index,
    Integer,
    String,
    UniqueConstraint,
    Uuid,
    func,
    text,
)
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.trust import (
    REVIEW_TEXT_MAX_LENGTH,
    AdminAction,
    AdminReason,
    ReportReason,
    ReportStatus,
    ReportTargetKind,
    ReviewStatus,
)

_OPEN = text("status = 'open'")


def _in_values(column: str, enum_type: type[StrEnum]) -> str:
    return f"{column} IN ({', '.join(repr(member.value) for member in enum_type)})"


class Review(Base):
    """What a buyer thought of one order they received, and the shop's answer."""

    __tablename__ = "reviews"
    __table_args__ = (
        CheckConstraint("rating >= 1 AND rating <= 5", name="review_rating_bounds"),
        CheckConstraint(_in_values("status", ReviewStatus), name="review_status_valid"),
        CheckConstraint(
            "(reply_text IS NULL) = (replied_at IS NULL)", name="review_reply_consistent"
        ),
        UniqueConstraint("order_id", name="uq_reviews_order_id"),
        Index("ix_reviews_business_status_created", "business_application_id", "status", "created_at"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    order_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("consumer_orders.id", ondelete="CASCADE"), nullable=False
    )
    author_user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True
    )
    business_application_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("business_onboarding_applications.id", ondelete="CASCADE"), nullable=False
    )
    rating: Mapped[int] = mapped_column(Integer, nullable=False)
    text: Mapped[str | None] = mapped_column(String(REVIEW_TEXT_MAX_LENGTH), nullable=True)
    status: Mapped[str] = mapped_column(String(16), nullable=False)
    reply_text: Mapped[str | None] = mapped_column(String(REVIEW_TEXT_MAX_LENGTH), nullable=True)
    replied_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    replied_by_user_id: Mapped[uuid.UUID | None] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="SET NULL"), nullable=True
    )
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )


class Report(Base):
    __tablename__ = "reports"
    __table_args__ = (
        CheckConstraint(_in_values("target_kind", ReportTargetKind), name="report_target_kind_valid"),
        CheckConstraint(_in_values("reason_code", ReportReason), name="report_reason_valid"),
        CheckConstraint(_in_values("status", ReportStatus), name="report_status_valid"),
        # Pressing the button again does not add to the queue.
        Index(
            "uq_reports_one_open_per_reporter",
            "reporter_user_id",
            "target_kind",
            "target_id",
            unique=True,
            sqlite_where=_OPEN,
            postgresql_where=_OPEN,
        ),
        Index("ix_reports_status_created", "status", "created_at"),
        Index("ix_reports_target", "target_kind", "target_id"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    reporter_user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=False
    )
    target_kind: Mapped[str] = mapped_column(String(16), nullable=False)
    # A review, or the application behind a business.
    target_id: Mapped[uuid.UUID] = mapped_column(Uuid, nullable=False)
    reason_code: Mapped[str] = mapped_column(String(32), nullable=False)
    text: Mapped[str | None] = mapped_column(String(REVIEW_TEXT_MAX_LENGTH), nullable=True)
    status: Mapped[str] = mapped_column(String(16), nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    decided_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)


class AdminAuditEvent(Base):
    """Append-only: who did what as a moderator, and why."""

    __tablename__ = "admin_audit_events"
    __table_args__ = (
        CheckConstraint(_in_values("action", AdminAction), name="admin_audit_action_valid"),
        CheckConstraint(_in_values("reason_code", AdminReason), name="admin_audit_reason_valid"),
        Index("ix_admin_audit_events_created", "created_at"),
        Index("ix_admin_audit_events_target", "target_kind", "target_id"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    actor_user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="RESTRICT"), nullable=False
    )
    action: Mapped[str] = mapped_column(String(32), nullable=False)
    target_kind: Mapped[str] = mapped_column(String(16), nullable=False)
    target_id: Mapped[uuid.UUID] = mapped_column(Uuid, nullable=False)
    reason_code: Mapped[str] = mapped_column(String(32), nullable=False)
    note: Mapped[str | None] = mapped_column(String(REVIEW_TEXT_MAX_LENGTH), nullable=True)
    before: Mapped[dict[str, Any]] = mapped_column(JSON, nullable=False)
    after: Mapped[dict[str, Any]] = mapped_column(JSON, nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
