"""Owner contracts for the minimum order, delivery fee and discounts."""

from __future__ import annotations

import uuid
from datetime import datetime
from enum import StrEnum

from pydantic import AwareDatetime, BaseModel, ConfigDict, Field, model_validator

from app.domain.trade_rules import DISCOUNT_PERCENT_MAX, TRADE_AMOUNT_MAX_MINOR, DeliveryMode


class OrderRulesBody(BaseModel):
    """Used for both reading and replacing the rules."""

    model_config = ConfigDict(extra="forbid")

    # Null means any amount can be ordered.
    min_order_minor: int | None = Field(ge=1, le=TRADE_AMOUNT_MAX_MINOR)


class DeliverySettingsBody(BaseModel):
    """Used for both reading and replacing the settings."""

    model_config = ConfigDict(extra="forbid")

    mode: DeliveryMode
    # Zero means delivery is always free.
    flat_fee_minor: int | None = Field(default=None, ge=0, le=TRADE_AMOUNT_MAX_MINOR)
    # Orders of at least this much are delivered free; null means none are.
    free_over_minor: int | None = Field(default=None, ge=1, le=TRADE_AMOUNT_MAX_MINOR)

    @model_validator(mode="after")
    def _fits_the_mode(self) -> "DeliverySettingsBody":
        if (self.mode == DeliveryMode.FLAT) != (self.flat_fee_minor is not None):
            raise ValueError("flat_fee_minor goes with mode flat")
        if self.mode != DeliveryMode.FLAT and self.free_over_minor is not None:
            raise ValueError("free_over_minor goes with mode flat")
        return self


class DiscountCreateRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    # Null means everything the business sells.
    catalog_item_id: uuid.UUID | None = None
    percent: int | None = Field(default=None, ge=1, le=DISCOUNT_PERCENT_MAX)
    amount_minor: int | None = Field(default=None, ge=1, le=TRADE_AMOUNT_MAX_MINOR)
    # Null starts now.
    starts_at: AwareDatetime | None = None
    ends_at: AwareDatetime | None = None

    @model_validator(mode="after")
    def _one_value(self) -> "DiscountCreateRequest":
        if (self.percent is None) == (self.amount_minor is None):
            raise ValueError("send either percent or amount_minor")
        return self


class DiscountState(StrEnum):
    SCHEDULED = "scheduled"
    RUNNING = "running"
    ENDED = "ended"


class DiscountView(BaseModel):
    discount_id: uuid.UUID
    catalog_item_id: uuid.UUID | None
    catalog_item_title: str | None
    percent: int | None
    amount_minor: int | None
    starts_at: datetime
    ends_at: datetime | None
    state: DiscountState


class DiscountListResponse(BaseModel):
    discounts: list[DiscountView]
