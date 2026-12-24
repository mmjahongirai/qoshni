"""What Payme and Click told us about paying for an order."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import (
    BigInteger,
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

_LIVE = text("state IN ('created', 'performed')")


class ProviderPayment(Base):
    """One attempt to pay for one order. The platform never holds this money."""

    __tablename__ = "provider_payments"
    __table_args__ = (
        CheckConstraint("provider IN ('payme', 'click')", name="provider_payment_provider_valid"),
        CheckConstraint(
            "state IN ('created', 'performed', 'cancelled', 'refunded')",
            name="provider_payment_state_valid",
        ),
        CheckConstraint("amount_minor > 0", name="provider_payment_amount_positive"),
        UniqueConstraint("provider", "external_id", name="uq_provider_payments_external_id"),
        # An order cannot be paid twice, whatever arrives at the same moment.
        Index(
            "uq_provider_payments_one_live_per_order",
            "order_id",
            unique=True,
            sqlite_where=_LIVE,
            postgresql_where=_LIVE,
        ),
        Index("ix_provider_payments_order_id", "order_id"),
        Index("ix_provider_payments_statement", "provider", "merchant_ref", "provider_time_ms"),
    )

    # A number, because Click identifies our side of a payment by an integer.
    id: Mapped[int] = mapped_column(
        BigInteger().with_variant(Integer, "sqlite"), primary_key=True, autoincrement=True
    )
    provider: Mapped[str] = mapped_column(String(16), nullable=False)
    external_id: Mapped[str] = mapped_column(String(64), nullable=False)
    # Whose account got the money: the Payme cash desk or the Click service.
    merchant_ref: Mapped[str] = mapped_column(String(64), nullable=False)
    order_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("consumer_orders.id", ondelete="RESTRICT"), nullable=False
    )
    amount_minor: Mapped[int] = mapped_column(BigInteger, nullable=False)
    state: Mapped[str] = mapped_column(String(16), nullable=False)
    cancel_reason: Mapped[int | None] = mapped_column(Integer, nullable=True)
    # When the payment began by the provider's clock.
    provider_time_ms: Mapped[int] = mapped_column(BigInteger, nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    performed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    cancelled_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
