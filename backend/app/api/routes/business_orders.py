"""Business-owner order inbox and decisions on the order state machine."""

from __future__ import annotations

import uuid
from datetime import datetime

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.order_placement import (
    DeliveryAddressView,
    OrderLineSnapshotView,
    OrderPlacementErrorResponse,
    PlaceOrderResponse,
)
from app.core.database import get_db
from app.db.models.business_profile import BusinessBranch
from app.services.auth.principal import AuthenticatedPrincipal
from app.domain.checkout_fulfillment import CheckoutFulfillmentType
from app.domain.order_lifecycle import (
    ConsumerOrderFulfillmentStatus,
    ConsumerOrderPaymentMethod,
    ConsumerOrderPaymentStatus,
    ConsumerOrderStatus,
)
from app.services.checkout.reservation_maintenance import sweep_stale_reservations
from app.services.checkout.sql_order_repository import (
    BUSINESS_ORDER_LIST_MAX,
    FULFILLMENT_TARGETS,
    CashCollectionOutcome,
    FulfillmentUpdateOutcome,
    OrderAcceptanceOutcome,
    OrderRejectionOutcome,
    SqlOrderLifecycleService,
)

router = APIRouter(
    prefix="/business/onboarding/applications/{application_id}/orders",
    tags=["business-orders"],
)


class OrderRejectionRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    reason: str | None = Field(default=None, max_length=256)


class FulfillmentUpdateRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    fulfillment_status: ConsumerOrderFulfillmentStatus


class BusinessOrderView(BaseModel):
    order_id: uuid.UUID
    # Null when the serving branch is not known.
    branch_id: uuid.UUID | None
    branch_name: str | None
    status: ConsumerOrderStatus
    payment_status: ConsumerOrderPaymentStatus
    fulfillment_status: ConsumerOrderFulfillmentStatus
    currency_code: str
    subtotal_minor: int
    discount_minor: int
    delivery_fee_minor: int
    total_minor: int
    fulfillment_type: CheckoutFulfillmentType
    # Shown only while the shop still has to come to the buyer.
    delivery_address: DeliveryAddressView | None
    delivery_distance_m: int | None
    payment_method: ConsumerOrderPaymentMethod
    cash_collected_at: datetime | None
    created_at: datetime
    updated_at: datetime
    lines: list[OrderLineSnapshotView]


class BusinessOrderListResponse(BaseModel):
    orders: list[BusinessOrderView]


def _needed_address(record) -> dict | None:
    open_order = record.status in {
        ConsumerOrderStatus.PENDING_ACCEPTANCE,
        ConsumerOrderStatus.ACCEPTED,
    }
    done = record.fulfillment_status == ConsumerOrderFulfillmentStatus.FULFILLED
    return record.delivery_address if open_order and not done else None


def _lines(record) -> list[OrderLineSnapshotView]:
    return [
        OrderLineSnapshotView(
            business_stable_id=line.business_stable_id,
            catalog_item_stable_id=line.catalog_item_stable_id,
            title_snapshot=line.title_snapshot,
            quantity=line.quantity,
            unit_price_minor=line.unit_price_minor,
            line_subtotal_minor=line.line_subtotal_minor,
            currency_code=line.currency_code,
        )
        for line in record.lines
    ]


def _not_found() -> JSONResponse:
    return JSONResponse(
        status_code=404,
        content=OrderPlacementErrorResponse(
            code="not_found",
            message="Business not found.",
        ).model_dump(),
    )


@router.get(
    "",
    response_model=BusinessOrderListResponse,
    responses={404: {"model": OrderPlacementErrorResponse}},
)
def get_business_orders(
    application_id: uuid.UUID,
    limit: int = Query(default=50, ge=1, le=BUSINESS_ORDER_LIST_MAX),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BusinessOrderListResponse | JSONResponse:
    """Orders containing this business's items, newest first.

    Stale holds are expired first, so an order nobody accepted in time shows
    as ``expired`` instead of waiting forever.
    """
    sweep_stale_reservations(session, worker_id="business-order-inbox", record=False)
    records = SqlOrderLifecycleService(session).list_business_orders(
        owner_user_id=principal.user_id,
        business_application_id=application_id,
        limit=limit,
    )
    if records is None:
        session.rollback()
        return _not_found()
    session.commit()
    branch_ids = {record.branch_id for record in records if record.branch_id is not None}
    branch_names: dict[uuid.UUID | None, str] = {}
    if branch_ids:
        branch_names = {
            branch_id: name
            for branch_id, name in session.query(BusinessBranch.id, BusinessBranch.name).filter(
                BusinessBranch.id.in_(branch_ids)
            )
        }
    return BusinessOrderListResponse(
        orders=[
            BusinessOrderView(
                order_id=record.order_id,
                branch_id=record.branch_id,
                branch_name=branch_names.get(record.branch_id),
                status=record.status,
                payment_status=record.payment_status,
                fulfillment_status=record.fulfillment_status,
                currency_code=record.currency_code,
                subtotal_minor=record.subtotal_minor,
                discount_minor=record.discount_minor,
                delivery_fee_minor=record.delivery_fee_minor,
                total_minor=record.total_minor,
                fulfillment_type=record.fulfillment_type,
                delivery_address=_needed_address(record),
                delivery_distance_m=record.delivery_distance_m,
                payment_method=record.payment_method,
                cash_collected_at=record.cash_collected_at,
                created_at=record.created_at,
                updated_at=record.updated_at,
                lines=_lines(record),
            )
            for record in records
        ]
    )


@router.post(
    "/{order_id}/acceptance",
    response_model=PlaceOrderResponse,
    responses={
        404: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
    },
)
def post_accept_order(
    application_id: uuid.UUID,
    order_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> PlaceOrderResponse | JSONResponse:
    """Accept a waiting order. Its held stock is sold (leaves on-hand)."""
    sweep_stale_reservations(session, worker_id="business-order-accept", record=False)
    result = SqlOrderLifecycleService(session).accept_order(
        owner_user_id=principal.user_id,
        business_application_id=application_id,
        order_id=order_id,
    )
    if result.record is None:
        session.rollback()
        missing = result.outcome == OrderAcceptanceOutcome.NOT_FOUND
        return JSONResponse(
            status_code=404 if missing else 409,
            content=OrderPlacementErrorResponse(
                code=result.outcome.value,
                message="Order not found." if missing else "This order cannot be accepted.",
            ).model_dump(),
        )
    session.commit()
    return _order_response(
        result.record,
        replay=result.outcome == OrderAcceptanceOutcome.REPLAY,
    )


def _order_response(record, *, replay: bool) -> PlaceOrderResponse:
    return PlaceOrderResponse(
        order_id=record.order_id,
        status=record.status,
        payment_status=record.payment_status,
        fulfillment_status=record.fulfillment_status,
        currency_code=record.currency_code,
        subtotal_minor=record.subtotal_minor,
        discount_minor=record.discount_minor,
        delivery_fee_minor=record.delivery_fee_minor,
        total_minor=record.total_minor,
        checkout_correlation_id=record.checkout_correlation_id,
        fulfillment_type=record.fulfillment_type,
        payment_method=record.payment_method,
        idempotent_replay=replay,
        created_at=record.created_at,
        lines=[
            OrderLineSnapshotView(
                business_stable_id=line.business_stable_id,
                catalog_item_stable_id=line.catalog_item_stable_id,
                title_snapshot=line.title_snapshot,
                quantity=line.quantity,
                unit_price_minor=line.unit_price_minor,
                line_subtotal_minor=line.line_subtotal_minor,
                currency_code=line.currency_code,
            )
            for line in record.lines
        ],
    )


@router.post(
    "/{order_id}/rejection",
    response_model=PlaceOrderResponse,
    responses={
        404: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
    },
)
def post_reject_order(
    application_id: uuid.UUID,
    order_id: uuid.UUID,
    body: OrderRejectionRequest | None = None,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> PlaceOrderResponse | JSONResponse:
    reason = "business_rejected" if body is None or not body.reason else body.reason
    result = SqlOrderLifecycleService(session).reject_order(
        owner_user_id=principal.user_id,
        business_application_id=application_id,
        order_id=order_id,
        reason=reason,
    )
    if result.outcome == OrderRejectionOutcome.NOT_FOUND or result.record is None:
        session.rollback()
        status = 404 if result.outcome == OrderRejectionOutcome.NOT_FOUND else 409
        return JSONResponse(
            status_code=status,
            content=OrderPlacementErrorResponse(
                code=result.outcome.value,
                message=(
                    "Order not found."
                    if result.outcome == OrderRejectionOutcome.NOT_FOUND
                    else "This order cannot be rejected."
                ),
            ).model_dump(),
        )
    session.commit()
    return _order_response(
        result.record,
        replay=result.outcome == OrderRejectionOutcome.REPLAY,
    )


@router.post(
    "/{order_id}/fulfillment",
    response_model=PlaceOrderResponse,
    responses={
        404: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
        422: {"model": OrderPlacementErrorResponse},
    },
)
def post_update_fulfillment(
    application_id: uuid.UUID,
    order_id: uuid.UUID,
    body: FulfillmentUpdateRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> PlaceOrderResponse | JSONResponse:
    """Mark an accepted order ready, on its way, or handed over.

    Only ``ready``, ``out_for_delivery`` (not for pickup) and ``fulfilled``
    can be set here, and steps never go backwards.
    """
    if body.fulfillment_status not in FULFILLMENT_TARGETS:
        return JSONResponse(
            status_code=422,
            content=OrderPlacementErrorResponse(
                code="invalid_fulfillment_status",
                message="Only ready, out_for_delivery or fulfilled can be set.",
            ).model_dump(),
        )
    result = SqlOrderLifecycleService(session).update_fulfillment(
        owner_user_id=principal.user_id,
        business_application_id=application_id,
        order_id=order_id,
        target=body.fulfillment_status,
    )
    if result.record is None:
        session.rollback()
        missing = result.outcome == FulfillmentUpdateOutcome.NOT_FOUND
        return JSONResponse(
            status_code=404 if missing else 409,
            content=OrderPlacementErrorResponse(
                code=result.outcome.value,
                message="Order not found." if missing else "This order cannot move to that step.",
            ).model_dump(),
        )
    session.commit()
    return _order_response(
        result.record,
        replay=result.outcome == FulfillmentUpdateOutcome.REPLAY,
    )


@router.post(
    "/{order_id}/cash-collected",
    response_model=PlaceOrderResponse,
    responses={
        404: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
    },
)
def post_cash_collected(
    application_id: uuid.UUID,
    order_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> PlaceOrderResponse | JSONResponse:
    """The shop says it got the buyer's cash. No money moves through the platform."""
    result = SqlOrderLifecycleService(session).collect_cash(
        actor_user_id=principal.user_id,
        business_application_id=application_id,
        order_id=order_id,
    )
    if result.record is None:
        session.rollback()
        missing = result.outcome == CashCollectionOutcome.NOT_FOUND
        return JSONResponse(
            status_code=404 if missing else 409,
            content=OrderPlacementErrorResponse(
                code=result.outcome.value,
                message="Order not found." if missing else "This order cannot be marked as paid.",
            ).model_dump(),
        )
    session.commit()
    return _order_response(result.record, replay=result.outcome == CashCollectionOutcome.REPLAY)
