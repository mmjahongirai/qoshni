"""Push notification tokens for the devices a user is signed in on."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import (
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
from app.domain.push_devices import PUSH_PLATFORMS, PUSH_TOKEN_MAX_LENGTH

_PLATFORMS_SQL = ", ".join(f"'{platform}'" for platform in PUSH_PLATFORMS)


class PushDeviceToken(Base):
    """One device's push token, owned by the user last signed in on it.

    A token is unique: when another account signs in on the same device, the
    row moves to that account instead of both accounts receiving its pushes.
    """

    __tablename__ = "push_device_tokens"
    __table_args__ = (
        CheckConstraint(f"platform IN ({_PLATFORMS_SQL})", name="push_device_token_platform_valid"),
        UniqueConstraint("token", name="uq_push_device_tokens_token"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True
    )
    token: Mapped[str] = mapped_column(String(PUSH_TOKEN_MAX_LENGTH), nullable=False)
    platform: Mapped[str] = mapped_column(String(16), nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    last_seen_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
