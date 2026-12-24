"""Typed checkout preparation contract (catalog authority not yet available)."""

from __future__ import annotations

import uuid
from datetime import datetime

from pydantic import BaseModel, ConfigDict, Field

from app.domain.checkout_fulfillment import CheckoutFulfillmentType, DeliveryProblem
from app.domain.checkout_limits import (
    CHECKOUT_MAX_DISTINCT_LINES,
    CHECKOUT_MAX_LINE_QUANTITY,
    CHECKOUT_MIN_LINE_QUANTITY,
)


class CheckoutCartLineRequest(BaseModel):
    # Clients may not submit per-line prices or titles; the catalog is the only price source.
    model_config = ConfigDict(extra="forbid")

    business_stable_id: str = Field(min_length=1, max_length=128)
    catalog_item_stable_id: str = Field(min_length=1, max_length=128)
    quantity: int = Field(
        ge=CHECKOUT_MIN_LINE_QUANTITY,
        le=CHECKOUT_MAX_LINE_QUANTITY,
    )


class CheckoutPrepareRequest(BaseModel):
    fulfillment_type: CheckoutFulfillmentType
    cart_revision: int | None = Field(default=None, ge=0)
    lines: list[CheckoutCartLineRequest] = Field(
        min_length=1,
        max_length=CHECKOUT_MAX_DISTINCT_LINES,
    )
    client_submitted_total_minor: int | None = Field(default=None, ge=0)
    # Where to bring the order; needed for everything except pickup.
    saved_place_id: uuid.UUID | None = None
    # The distance is counted from this branch when the business has several.
    branch_id: uuid.UUID | None = None


class CheckoutPrepareUnavailableResponse(BaseModel):
    code: str
    message: str


class CheckoutPrepareValidationErrorResponse(BaseModel):
    code: str
    message: str


class CheckoutPreparedLineView(BaseModel):
    business_stable_id: str
    catalog_item_stable_id: str
    quantity: int
    unit_price_minor: int
    line_subtotal_minor: int
    currency_code: str
    title_snapshot: str


class CheckoutPrepareSuccessResponse(BaseModel):
    session_correlation_id: str
    quoted_at: datetime
    currency_code: str
    subtotal_minor: int
    discount_minor: int
    delivery_fee_minor: int
    tax_minor: int
    total_minor: int
    # Smallest order the business takes, before discounts; null means any.
    minimum_order_minor: int | None = None
    meets_minimum: bool = True
    # False when the order was to be brought to the buyer and cannot be.
    delivery_available: bool = True
    delivery_problem: DeliveryProblem | None = None
    delivery_distance_m: int | None = None
    lines: list[CheckoutPreparedLineView]
    cart_revision: int | None = None
    is_demo_pricing: bool = False


def new_checkout_correlation_id() -> str:
    return f"chk-{uuid.uuid4()}"
