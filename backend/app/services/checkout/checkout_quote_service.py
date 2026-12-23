"""Server-issued checkout quotes (only when catalog authority is operational)."""

from __future__ import annotations

import uuid
from dataclasses import dataclass
from datetime import UTC, datetime, timedelta
from enum import StrEnum

from sqlalchemy.orm import Session

from app.api.schemas.checkout_preparation import CheckoutCartLineRequest, CheckoutPrepareRequest
from app.db.models.consumer_orders import CheckoutQuote, CheckoutQuoteLine
from app.db.models.saved_places import UserSavedPlace
from app.domain.checkout_fulfillment import (
    DELIVERY_PROBLEM_MESSAGES,
    CheckoutFulfillmentType,
)
from app.domain.checkout_limits import CHECKOUT_CURRENCY_UZS
from app.services.checkout.catalog_authority import ConsumerCatalogAuthority
from app.services.checkout.order_charges import order_charges
from app.services.checkout.order_placement_store import fingerprint_place_order_request
from app.services.checkout.preparation_service import validate_prepare_request

CHECKOUT_QUOTE_TTL = timedelta(minutes=15)


class CheckoutQuoteErrorCode(StrEnum):
    VALIDATION_FAILED = "validation_failed"
    AUTHORITATIVE_CATALOG_UNAVAILABLE = "authoritative_catalog_unavailable"
    BELOW_MINIMUM_ORDER = "below_minimum_order"
    DELIVERY_UNAVAILABLE = "delivery_unavailable"
    ADDRESS_REQUIRED = "address_required"
    BRANCH_REQUIRED = "branch_required"
    OUT_OF_DELIVERY_AREA = "out_of_delivery_area"


@dataclass(frozen=True, slots=True)
class CheckoutQuoteError:
    code: CheckoutQuoteErrorCode
    message: str


@dataclass(frozen=True, slots=True)
class IssuedCheckoutQuote:
    quote_id: uuid.UUID
    pricing_revision: int
    expires_at: datetime
    subtotal_minor: int
    discount_minor: int
    delivery_fee_minor: int
    total_minor: int
    currency_code: str


def _fingerprint(
    *,
    fulfillment_type: CheckoutFulfillmentType,
    lines: list[CheckoutCartLineRequest],
) -> str:
    payload = {
        "fulfillment_type": fulfillment_type.value,
        "lines": [
            {
                "business_stable_id": line.business_stable_id,
                "catalog_item_stable_id": line.catalog_item_stable_id,
                "quantity": line.quantity,
            }
            for line in lines
        ],
    }
    return fingerprint_place_order_request(payload)


def issue_checkout_quote(
    session: Session,
    *,
    buyer_user_id: uuid.UUID,
    catalog: ConsumerCatalogAuthority,
    fulfillment_type: CheckoutFulfillmentType,
    lines: list[CheckoutCartLineRequest],
    cart_revision: int | None = None,
    place: UserSavedPlace | None = None,
    branch_id: uuid.UUID | None = None,
) -> IssuedCheckoutQuote | CheckoutQuoteError:
    validation = validate_prepare_request(
        CheckoutPrepareRequest(fulfillment_type=fulfillment_type, lines=lines)
    )
    if validation is not None:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message=validation.message,
        )

    if not catalog.is_operational():
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.AUTHORITATIVE_CATALOG_UNAVAILABLE,
            message="Cannot issue server quotes without authoritative catalog pricing.",
        )

    fingerprint = _fingerprint(fulfillment_type=fulfillment_type, lines=lines)
    snapshots: list[CheckoutQuoteLine] = []
    subtotal = 0
    pricing_revision = 1

    for line in lines:
        authority = catalog.resolve_line(
            business_stable_id=line.business_stable_id,
            catalog_item_stable_id=line.catalog_item_stable_id,
            requested_quantity=line.quantity,
        )
        if authority is None or authority.unit_price_minor < 0:
            return CheckoutQuoteError(
                code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
                message="Line is not quotable from authoritative catalog.",
            )
        if authority.currency_code != CHECKOUT_CURRENCY_UZS:
            return CheckoutQuoteError(
                code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
                message="Line is not quotable from authoritative catalog.",
            )
        line_subtotal = authority.unit_price_minor * line.quantity
        subtotal += line_subtotal
        pricing_revision = max(pricing_revision, authority.pricing_revision)
        snapshots.append(
            CheckoutQuoteLine(
                business_stable_id=line.business_stable_id,
                catalog_item_stable_id=line.catalog_item_stable_id,
                title_snapshot=authority.title_snapshot,
                quantity=line.quantity,
                unit_price_minor=authority.unit_price_minor,
                line_subtotal_minor=line_subtotal,
                currency_code=authority.currency_code,
                catalog_pricing_revision=authority.pricing_revision,
            )
        )

    now = datetime.now(UTC)
    charges = order_charges(
        session,
        snapshots,
        now=now,
        fulfillment_type=fulfillment_type,
        place=place,
        branch_id=branch_id,
    )
    if charges.delivery_problem is not None:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode(charges.delivery_problem.value),
            message=DELIVERY_PROBLEM_MESSAGES[charges.delivery_problem],
        )
    if not charges.meets_minimum:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.BELOW_MINIMUM_ORDER,
            message="The order is below the minimum of this business.",
        )
    total = subtotal - charges.discount_minor + charges.delivery_fee_minor
    quote_id = uuid.uuid4()
    expires_at = now + CHECKOUT_QUOTE_TTL
    quote = CheckoutQuote(
        id=quote_id,
        buyer_user_id=buyer_user_id,
        request_fingerprint=fingerprint,
        fulfillment_type=fulfillment_type.value,
        currency_code=CHECKOUT_CURRENCY_UZS,
        subtotal_minor=subtotal,
        discount_minor=charges.discount_minor,
        delivery_fee_minor=charges.delivery_fee_minor,
        total_minor=total,
        pricing_revision=pricing_revision,
        cart_revision=cart_revision,
        expires_at=expires_at,
    )
    for row in snapshots:
        row.quote_id = quote_id
    quote.lines = snapshots
    session.add(quote)
    session.flush()

    return IssuedCheckoutQuote(
        quote_id=quote_id,
        pricing_revision=pricing_revision,
        expires_at=expires_at,
        subtotal_minor=subtotal,
        discount_minor=charges.discount_minor,
        delivery_fee_minor=charges.delivery_fee_minor,
        total_minor=total,
        currency_code=CHECKOUT_CURRENCY_UZS,
    )


def validate_quote_for_placement(
    session: Session,
    *,
    buyer_user_id: uuid.UUID,
    server_quote_id: uuid.UUID,
    server_quote_revision: int,
    request_fingerprint: str,
    fulfillment_type: CheckoutFulfillmentType,
    lines: list[CheckoutCartLineRequest],
    catalog: ConsumerCatalogAuthority | None = None,
    now: datetime | None = None,
    place: UserSavedPlace | None = None,
    branch_id: uuid.UUID | None = None,
) -> CheckoutQuoteError | None:
    quote = session.get(CheckoutQuote, server_quote_id)
    if quote is None or quote.buyer_user_id != buyer_user_id:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="Checkout quote not found for buyer.",
        )
    expires_at = quote.expires_at
    if expires_at.tzinfo is None:
        expires_at = expires_at.replace(tzinfo=UTC)
    if expires_at <= datetime.now(UTC):
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="Checkout quote has expired.",
        )
    if quote.pricing_revision != server_quote_revision:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="Checkout quote revision is stale.",
        )
    if quote.fulfillment_type != fulfillment_type.value:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="Fulfillment does not match quoted request.",
        )
    expected_fp = _fingerprint(fulfillment_type=fulfillment_type, lines=lines)
    if quote.request_fingerprint != expected_fp:
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="Checkout quote does not match placement fingerprint.",
        )
    if catalog is not None:
        drift = _catalog_drift_error(quote, catalog)
        if drift is not None:
            return drift
    # Same lines and unit prices as quoted, so only the discount and delivery can differ.
    charges = order_charges(
        session,
        quote.lines,
        now=now or datetime.now(UTC),
        fulfillment_type=fulfillment_type,
        place=place,
        branch_id=branch_id,
    )
    if (
        not charges.delivery_available
        or charges.discount_minor != quote.discount_minor
        or charges.delivery_fee_minor != quote.delivery_fee_minor
    ):
        return CheckoutQuoteError(
            code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
            message="The discount or delivery changed since the quote; request a new quote.",
        )
    return None


def _catalog_drift_error(
    quote: CheckoutQuote,
    catalog: ConsumerCatalogAuthority,
) -> CheckoutQuoteError | None:
    """Reject placement when any quoted line is no longer priced as it was quoted."""
    for quoted in quote.lines:
        current = catalog.resolve_line(
            business_stable_id=quoted.business_stable_id,
            catalog_item_stable_id=quoted.catalog_item_stable_id,
            requested_quantity=quoted.quantity,
        )
        if current is None:
            return CheckoutQuoteError(
                code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
                message="A quoted item is no longer available; request a new quote.",
            )
        revision_changed = (
            quoted.catalog_pricing_revision is not None
            and quoted.catalog_pricing_revision != current.pricing_revision
        )
        if (
            revision_changed
            or current.unit_price_minor != quoted.unit_price_minor
            or current.currency_code != quoted.currency_code
        ):
            return CheckoutQuoteError(
                code=CheckoutQuoteErrorCode.VALIDATION_FAILED,
                message="Catalog pricing changed since the quote; request a new quote.",
            )
    return None
