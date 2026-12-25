"""Place-order request/response contracts."""

from __future__ import annotations

import uuid
from datetime import datetime

from pydantic import BaseModel, Field

from app.api.schemas.checkout_preparation import CheckoutCartLineRequest
from app.api.schemas.saved_places import AddressParts
from app.domain.checkout_fulfillment import CheckoutFulfillmentType
from app.domain.online_payment import OnlinePaymentProvider
from app.domain.order_lifecycle import (
    ConsumerOrderFulfillmentStatus,
    ConsumerOrderPaymentMethod,
    ConsumerOrderPaymentStatus,
    ConsumerOrderStatus,
)


class PlaceOrderRequest(BaseModel):
    fulfillment_type: CheckoutFulfillmentType
    checkout_correlation_id: str = Field(min_length=1, max_length=128)
    server_quote_id: str | None = Field(default=None, max_length=128)
    server_quote_revision: int | None = Field(default=None, ge=0)
    lines: list[CheckoutCartLineRequest] = Field(min_length=1)
    client_submitted_total_minor: int | None = Field(default=None, ge=0)
    # Required only when the business runs several branches.
    branch_id: uuid.UUID | None = None
    # Where to bring the order; needed for everything except pickup.
    saved_place_id: uuid.UUID | None = None


class DeliveryAddressView(AddressParts):
    """The buyer's address as it was when the order was placed."""

    latitude: float
    longitude: float
    description: str | None = None


class OrderLineSnapshotView(BaseModel):
    business_stable_id: str
    catalog_item_stable_id: str
    title_snapshot: str
    quantity: int
    unit_price_minor: int
    line_subtotal_minor: int
    currency_code: str


class PlaceOrderResponse(BaseModel):
    order_id: uuid.UUID
    status: ConsumerOrderStatus
    payment_status: ConsumerOrderPaymentStatus
    fulfillment_status: ConsumerOrderFulfillmentStatus
    currency_code: str
    subtotal_minor: int
    discount_minor: int
    delivery_fee_minor: int
    total_minor: int
    checkout_correlation_id: str
    fulfillment_type: CheckoutFulfillmentType
    payment_method: ConsumerOrderPaymentMethod
    lines: list[OrderLineSnapshotView]
    idempotent_replay: bool
    created_at: datetime


class OrderPlacementErrorResponse(BaseModel):
    code: str
    message: str


class BuyerOrderView(BaseModel):
    """One of the signed-in buyer's own orders (price snapshots, not live prices)."""

    order_id: uuid.UUID
    status: ConsumerOrderStatus
    payment_status: ConsumerOrderPaymentStatus
    fulfillment_status: ConsumerOrderFulfillmentStatus
    currency_code: str
    subtotal_minor: int
    discount_minor: int
    delivery_fee_minor: int
    total_minor: int
    business_display_name: str | None
    # Null when the order has no serving branch.
    branch_name: str | None
    branch_address: str | None
    fulfillment_type: CheckoutFulfillmentType
    delivery_address: DeliveryAddressView | None
    payment_method: ConsumerOrderPaymentMethod
    # Ways to pay this order online now; empty while that is switched off.
    online_payment_providers: list[OnlinePaymentProvider] = []
    # True once the order was handed over and until it is reviewed.
    can_review: bool = False
    my_rating: int | None = None
    created_at: datetime
    updated_at: datetime
    lines: list[OrderLineSnapshotView]


class BuyerOrderListResponse(BaseModel):
    orders: list[BuyerOrderView]
