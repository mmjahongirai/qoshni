"""Delivery fee and discounts of a business."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import CheckConstraint, DateTime, ForeignKey, Integer, String, Uuid, func
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.domain.trade_rules import (
    BASIS_POINTS_PER_PERCENT,
    DELIVERY_PER_KM_MAX_MINOR,
    DELIVERY_RADIUS_MAX_M,
    DELIVERY_RADIUS_MIN_M,
    DISCOUNT_PERCENT_MAX,
    TRADE_AMOUNT_MAX_MINOR,
)


class BusinessDeliverySettings(Base):
    """A business without a row does not deliver."""

    __tablename__ = "business_delivery_settings"
    __table_args__ = (
        CheckConstraint("mode IN ('off', 'flat', 'distance')", name="delivery_mode_valid"),
        CheckConstraint("(mode = 'off') = (flat_fee_minor IS NULL)", name="delivery_flat_fee"),
        CheckConstraint(
            "flat_fee_minor IS NULL OR "
            f"(flat_fee_minor >= 0 AND flat_fee_minor <= {TRADE_AMOUNT_MAX_MINOR})",
            name="delivery_flat_fee_bounds",
        ),
        CheckConstraint(
            "free_over_minor IS NULL OR (mode != 'off' AND free_over_minor >= 1 "
            f"AND free_over_minor <= {TRADE_AMOUNT_MAX_MINOR})",
            name="delivery_free_over_bounds",
        ),
        CheckConstraint(
            "(mode = 'distance') = (per_km_minor IS NOT NULL)", name="delivery_per_km"
        ),
        CheckConstraint(
            "per_km_minor IS NULL OR "
            f"(per_km_minor >= 1 AND per_km_minor <= {DELIVERY_PER_KM_MAX_MINOR})",
            name="delivery_per_km_bounds",
        ),
        CheckConstraint(
            "radius_m IS NULL OR (mode != 'off' AND "
            f"radius_m >= {DELIVERY_RADIUS_MIN_M} AND radius_m <= {DELIVERY_RADIUS_MAX_M})",
            name="delivery_radius_bounds",
        ),
        CheckConstraint(
            "mode != 'distance' OR radius_m IS NOT NULL", name="delivery_distance_radius"
        ),
    )

    business_id: Mapped[uuid.UUID] = mapped_column(
        Uuid, ForeignKey("businesses.id", ondelete="CASCADE"), primary_key=True
    )
    mode: Mapped[str] = mapped_column(String(16), nullable=False)
    flat_fee_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    # Added to the flat fee for each started kilometre from the serving branch.
    per_km_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    # Furthest address served, in a straight line; null means any.
    radius_m: Mapped[int | None] = mapped_column(Integer, nullable=True)
    # Orders of at least this much, before discounts, are delivered free.
    free_over_minor: Mapped[int | None] = mapped_column(Integer, nullable=True)
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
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
