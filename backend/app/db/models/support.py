"""One question to support and its answer. A follow-up is a new ticket."""

from __future__ import annotations

import uuid
from datetime import datetime
from enum import StrEnum

from sqlalchemy import CheckConstraint, DateTime, ForeignKey, Index, String, Uuid, func
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.support import SUPPORT_TEXT_MAX_LENGTH, SupportCategory, SupportTicketStatus


def _in_values(column: str, enum_type: type[StrEnum]) -> str:
    return f"{column} IN ({', '.join(repr(member.value) for member in enum_type)})"


class SupportTicket(Base):
    __tablename__ = "support_tickets"
    __table_args__ = (
        CheckConstraint(_in_values("category", SupportCategory), name="support_category_valid"),
        CheckConstraint(_in_values("status", SupportTicketStatus), name="support_status_valid"),
        CheckConstraint(
            "(status = 'answered') = (answer_text IS NOT NULL AND answered_at IS NOT NULL)",
            name="support_answer_consistent",
        ),
        Index("ix_support_tickets_status_created", "status", "created_at"),
        Index("ix_support_tickets_user_created", "user_id", "created_at"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=False
    )
    order_id: Mapped[uuid.UUID | None] = mapped_column(
        Uuid, ForeignKey("consumer_orders.id", ondelete="SET NULL"), nullable=True
    )
    category: Mapped[str] = mapped_column(String(16), nullable=False)
    text: Mapped[str] = mapped_column(String(SUPPORT_TEXT_MAX_LENGTH), nullable=False)
    status: Mapped[str] = mapped_column(String(16), nullable=False)
    answer_text: Mapped[str | None] = mapped_column(String(SUPPORT_TEXT_MAX_LENGTH), nullable=True)
    answered_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    answered_by_user_id: Mapped[uuid.UUID | None] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="SET NULL"), nullable=True
    )
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
