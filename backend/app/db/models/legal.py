"""Who agreed to which version of the terms and the privacy policy, and when."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import CheckConstraint, DateTime, ForeignKey, String, Uuid
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.legal import LEGAL_VERSION_LENGTH


class UserConsent(Base):
    __tablename__ = "user_consents"
    __table_args__ = (
        CheckConstraint("document IN ('terms', 'privacy')", name="consent_document_valid"),
        CheckConstraint("language IN ('en', 'ru', 'uz')", name="consent_language_valid"),
    )

    user_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("users.id", ondelete="CASCADE"), primary_key=True
    )
    document: Mapped[str] = mapped_column(String(16), primary_key=True)
    version: Mapped[str] = mapped_column(String(LEGAL_VERSION_LENGTH), primary_key=True)
    # The language the person read it in.
    language: Mapped[str] = mapped_column(String(2), nullable=False)
    accepted_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
