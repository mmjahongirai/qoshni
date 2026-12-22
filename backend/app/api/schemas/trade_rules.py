"""Owner contracts for the minimum order and discounts."""

from __future__ import annotations

import uuid
from datetime import datetime
from enum import StrEnum

from pydantic import AwareDatetime, BaseModel, ConfigDict, Field, model_validator

from app.domain.trade_rules import DISCOUNT_PERCENT_MAX, TRADE_AMOUNT_MAX_MINOR


class OrderRulesBody(BaseModel):
    """Used for both reading and replacing the rules."""

    model_config = ConfigDict(extra="forbid")

    # Null means any amount can be ordered.
    min_order_minor: int | None = Field(ge=1, le=TRADE_AMOUNT_MAX_MINOR)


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
