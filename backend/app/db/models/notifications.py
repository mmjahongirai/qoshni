"""In-app notifications stored per recipient user."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import (
    CheckConstraint,
    DateTime,
    ForeignKey,
    Index,
    Integer,
    String,
    UniqueConstraint,
    Uuid,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.notifications import NOTIFICATION_KINDS

_KINDS_SQL = ", ".join(f"'{kind}'" for kind in NOTIFICATION_KINDS)


class UserNotification(Base):
    """One message for one user, e.g. "your order was accepted".

    Rows carry a kind and facts (order, business, total) instead of finished
    text, so the app shows them in the reader's language.
    """

    __tablename__ = "user_notifications"
    __table_args__ = (
        CheckConstraint(f"kind IN ({_KINDS_SQL})", name="user_notification_kind_valid"),
        UniqueConstraint(
            "recipient_user_id",
            "dedupe_key",
            name="uq_user_notification_recipient_dedupe",
        ),
        Index(
            "ix_user_notifications_recipient_created",
            "recipient_user_id",
            "created_at",
        ),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    recipient_user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=False
    )
    kind: Mapped[str] = mapped_column(String(32), nullable=False)
    dedupe_key: Mapped[str] = mapped_column(String(160), nullable=False)
    order_id: Mapped[uuid.UUID | None] = mapped_column(Uuid, nullable=True)
    business_application_id: Mapped[uuid.UUID | None] = mapped_column(Uuid, nullable=True)
    business_title: Mapped[str | None] = mapped_column(String(256), nullable=True)
    total_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    currency_code: Mapped[str | None] = mapped_column(String(8), nullable=True)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    read_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
