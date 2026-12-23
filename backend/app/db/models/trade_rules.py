"""Discounts a business gives on its own offerings."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import CheckConstraint, DateTime, ForeignKey, Integer, String, Uuid, func
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.trade_rules import (
    BASIS_POINTS_PER_PERCENT,
    DISCOUNT_PERCENT_MAX,
    TRADE_AMOUNT_MAX_MINOR,
)


class Discount(Base):
    __tablename__ = "discounts"
    __table_args__ = (
        CheckConstraint("scope IN ('all', 'item')", name="discount_scope_valid"),
        CheckConstraint("status IN ('active', 'ended')", name="discount_status_valid"),
        CheckConstraint(
            "(scope = 'item') = (catalog_item_id IS NOT NULL)", name="discount_scope_item"
        ),
        CheckConstraint(
            "(percent_bp IS NULL) != (amount_minor IS NULL)", name="discount_one_value"
        ),
        CheckConstraint(
            "percent_bp IS NULL OR (percent_bp >= 1 AND percent_bp <= "
            f"{DISCOUNT_PERCENT_MAX * BASIS_POINTS_PER_PERCENT})",
            name="discount_percent_bounds",
        ),
        CheckConstraint(
            f"amount_minor IS NULL OR (amount_minor >= 1 AND amount_minor <= {TRADE_AMOUNT_MAX_MINOR})",
            name="discount_amount_bounds",
        ),
        CheckConstraint("ends_at IS NULL OR ends_at > starts_at", name="discount_dates_ordered"),
    )

    id: Mapped[uuid.UUID] = mapped_column(Uuid, primary_key=True, default=uuid.uuid4)
    business_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("businesses.id", ondelete="CASCADE"), nullable=False, index=True
    )
    scope: Mapped[str] = mapped_column(String(8), nullable=False)
    catalog_item_id: Mapped[uuid.UUID | None] = mapped_column(
        Uuid, ForeignKey("consumer_catalog_items.id", ondelete="CASCADE"), nullable=True, index=True
    )
    percent_bp: Mapped[int | None] = mapped_column(Integer, nullable=True)
    amount_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    starts_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), nullable=False)
    ends_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True), nullable=True)
    status: Mapped[str] = mapped_column(String(8), nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
    )
