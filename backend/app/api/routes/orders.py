"""Consumer order placement.

Catalog stays fail-closed until ``QOSHNI_CONSUMER_CATALOG_ENABLED``. When the SQL
catalog is wired, stock holds use ``consumer_catalog_inventory`` in the same
transaction. The in-memory ledger remains only for test catalog overrides.
"""

from __future__ import annotations

import uuid
from datetime import datetime

from fastapi import APIRouter, Depends, Header, Query
from fastapi.responses import JSONResponse
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.deps.checkout import get_consumer_catalog_authority
from app.api.schemas.order_placement import (
    BuyerOrderListResponse,
    BuyerOrderView,
    OrderLineSnapshotView,
    OrderPlacementErrorResponse,
    PlaceOrderRequest,
    PlaceOrderResponse,
)
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import BusinessBranch
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.saved_places import UserSavedPlace
from app.domain.online_payment import OnlinePaymentProvider
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.business_profile.serving_branch import ServingBranchProblem, serving_branch
from app.services.checkout.catalog_authority import ConsumerCatalogAuthority
from app.services.checkout.checkout_quote_service import validate_quote_for_placement
from app.services.checkout.inventory_reservation_service import InventoryReservationService
from app.services.checkout.order_charges import order_charges
from app.services.checkout.order_placement_service import (
    OrderPlacementError,
    OrderPlacementErrorCode,
    OrderPlacementDependencies,
    PlaceOrderCommand,
    PlaceOrderSuccess,
    place_order,
    place_order_request_fingerprint,
)
from app.services.online_payments.checkout import payment_options
from app.services.saved_places.saved_place_service import address_snapshot, find_saved_place
from app.services.checkout.sql_catalog_authority import SqlConsumerCatalogAuthority
from app.services.checkout.sql_inventory import SqlCatalogInventoryService
from app.services.checkout.sql_order_repository import (
    BUYER_ORDER_LIST_MAX,
    SqlAlchemyOrderPlacementStore,
    SqlOrderLifecycleService,
    is_idempotency_unique_violation,
)
from app.services.checkout.order_placement_store import IdempotencyScope
from app.services.checkout.reservation_maintenance import sweep_stale_reservations
from app.services.search_discovery.stable_ids import application_id_from_stable_id
from app.services.trust.reviews import is_received, ratings_by_order

router = APIRouter(prefix="/orders", tags=["orders"])

# Shared only by test catalog overrides. The SQL catalog path builds a
# session-scoped ``SqlCatalogInventoryService`` per request.
_inventory_service = InventoryReservationService()


def _inventory_for(session: Session, catalog: ConsumerCatalogAuthority):
    if isinstance(catalog, SqlConsumerCatalogAuthority):
        return SqlCatalogInventoryService(session)
    return _inventory_service


def _replay_idempotent_order(
    session: Session,
    command: PlaceOrderCommand,
) -> PlaceOrderSuccess | OrderPlacementError | None:
    """After a unique-key conflict, return the committed order or a 409."""
    store = SqlAlchemyOrderPlacementStore(session)
    existing = store.get_idempotency(
        IdempotencyScope(
            buyer_user_id=command.buyer_user_id,
            operation="place_order",
            idempotency_key=command.idempotency_key.strip(),
        )
    )
    if existing is None:
        return None
    if existing.request_fingerprint != place_order_request_fingerprint(command):
        return OrderPlacementError(
            code=OrderPlacementErrorCode.IDEMPOTENCY_CONFLICT,
            message="Idempotency key was already used with a different request.",
        )
    order = store.get_order(existing.order_id)
    if order is None:
        return None
    return PlaceOrderSuccess(order=order, idempotent_replay=True)


def _error_status(code: OrderPlacementErrorCode) -> int:
    if code in {
        OrderPlacementErrorCode.VALIDATION_FAILED,
        OrderPlacementErrorCode.STALE_QUOTE,
        OrderPlacementErrorCode.INSUFFICIENT_STOCK,
        OrderPlacementErrorCode.UNSUPPORTED_MULTI_BUSINESS,
        OrderPlacementErrorCode.BRANCH_REQUIRED,
        OrderPlacementErrorCode.BRANCH_UNAVAILABLE,
        OrderPlacementErrorCode.BRANCH_CLOSED,
        OrderPlacementErrorCode.BELOW_MINIMUM_ORDER,
        OrderPlacementErrorCode.DELIVERY_UNAVAILABLE,
        OrderPlacementErrorCode.ADDRESS_REQUIRED,
        OrderPlacementErrorCode.OUT_OF_DELIVERY_AREA,
        OrderPlacementErrorCode.TOO_MANY_OPEN_ORDERS,
    }:
        return 400
    if code == OrderPlacementErrorCode.IDEMPOTENCY_CONFLICT:
        return 409
    if code in {
        OrderPlacementErrorCode.AUTHORITATIVE_CATALOG_UNAVAILABLE,
        OrderPlacementErrorCode.AUTHORITATIVE_INVENTORY_UNAVAILABLE,
    }:
        return 503
    return 400


def _order_response(success: PlaceOrderSuccess) -> PlaceOrderResponse:
    order = success.order
    return PlaceOrderResponse(
        order_id=order.order_id,
        status=order.status,
        payment_status=order.payment_status,
        fulfillment_status=order.fulfillment_status,
        currency_code=order.currency_code,
        subtotal_minor=order.subtotal_minor,
        discount_minor=order.discount_minor,
        delivery_fee_minor=order.delivery_fee_minor,
        total_minor=order.total_minor,
        checkout_correlation_id=order.checkout_correlation_id,
        fulfillment_type=order.fulfillment_type,
        payment_method=order.payment_method,
        idempotent_replay=success.idempotent_replay,
        created_at=order.created_at,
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
            for line in order.lines
        ],
    )


def _quote_validator(
    session: Session,
    catalog: ConsumerCatalogAuthority,
    now: datetime,
    place: UserSavedPlace | None,
):
    def validate(command: PlaceOrderCommand, fingerprint: str) -> OrderPlacementError | None:
        if command.server_quote_id is None or command.server_quote_revision is None:
            return OrderPlacementError(
                code=OrderPlacementErrorCode.STALE_QUOTE,
                message="Server quote is required.",
            )
        try:
            quote_id = uuid.UUID(command.server_quote_id)
        except ValueError:
            return OrderPlacementError(
                code=OrderPlacementErrorCode.STALE_QUOTE,
                message="Server quote identifier is invalid.",
            )
        error = validate_quote_for_placement(
            session,
            buyer_user_id=command.buyer_user_id,
            server_quote_id=quote_id,
            server_quote_revision=command.server_quote_revision,
            request_fingerprint=fingerprint,
            fulfillment_type=command.fulfillment_type,
            lines=command.lines,
            catalog=catalog,
            now=now,
            place=place,
            branch_id=command.branch_id,
        )
        if error is None:
            return None
        return OrderPlacementError(
            code=OrderPlacementErrorCode.STALE_QUOTE,
            message=error.message,
        )

    return validate


_BRANCH_PROBLEM_MESSAGES = {
    ServingBranchProblem.BRANCH_REQUIRED: "Choose the branch that should serve this order.",
    ServingBranchProblem.BRANCH_UNAVAILABLE: "This branch does not take orders.",
    ServingBranchProblem.BRANCH_CLOSED: "The branch is closed now.",
}


def _branch_resolver(session: Session, now: datetime):
    def resolve(command: PlaceOrderCommand) -> uuid.UUID | None | OrderPlacementError:
        # Placement has already refused orders that span several businesses.
        result = serving_branch(
            session,
            application_id=application_id_from_stable_id(command.lines[0].business_stable_id),
            requested_branch_id=command.branch_id,
            now=now,
        )
        if isinstance(result, ServingBranchProblem):
            return OrderPlacementError(
                code=OrderPlacementErrorCode(result.value),
                message=_BRANCH_PROBLEM_MESSAGES[result],
            )
        return result

    return resolve


@router.post(
    "",
    response_model=PlaceOrderResponse,
    responses={
        400: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
        503: {"model": OrderPlacementErrorResponse},
    },
)
def post_place_order(
    payload: PlaceOrderRequest,
    session: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    catalog: ConsumerCatalogAuthority = Depends(get_consumer_catalog_authority),
    idempotency_key: str | None = Header(default=None, alias="Idempotency-Key"),
) -> PlaceOrderResponse | JSONResponse:
    sweep_stale_reservations(session, worker_id="order-placement", record=False)
    session.commit()

    if not idempotency_key or not idempotency_key.strip():
        return JSONResponse(
            status_code=400,
            content=OrderPlacementErrorResponse(
                code="validation_failed",
                message="Idempotency-Key header is required.",
            ).model_dump(),
        )

    command = PlaceOrderCommand(
        buyer_user_id=principal.user_id,
        idempotency_key=idempotency_key.strip(),
        fulfillment_type=payload.fulfillment_type,
        checkout_correlation_id=payload.checkout_correlation_id,
        server_quote_id=payload.server_quote_id,
        server_quote_revision=payload.server_quote_revision,
        lines=payload.lines,
        client_submitted_total_minor=payload.client_submitted_total_minor,
        branch_id=payload.branch_id,
        saved_place_id=(
            payload.saved_place_id if payload.fulfillment_type.needs_address else None
        ),
    )
    # One moment for the whole request, so the quote and the order agree.
    now = utc_now()
    place = find_saved_place(session, principal.user_id, command.saved_place_id)
    deps = OrderPlacementDependencies(
        catalog=catalog,
        store=SqlAlchemyOrderPlacementStore(session),
        inventory=_inventory_for(session, catalog),
        validate_quote=_quote_validator(session, catalog, now, place),
        resolve_branch=_branch_resolver(session, now),
        charges=lambda lines, branch_id: order_charges(
            session,
            lines,
            now=now,
            fulfillment_type=command.fulfillment_type,
            place=place,
            branch_id=branch_id,
        ),
        delivery_address=None if place is None else address_snapshot(place),
        too_many_open_orders=SqlOrderLifecycleService(session).too_many_open_orders,
    )
    result = place_order(command, deps)
    if isinstance(result, OrderPlacementError):
        session.rollback()
        return JSONResponse(
            status_code=_error_status(result.code),
            content=OrderPlacementErrorResponse(
                code=result.code.value,
                message=result.message,
            ).model_dump(mode="json"),
        )
    assert isinstance(result, PlaceOrderSuccess)
    if not result.idempotent_replay:
        try:
            session.commit()
        except IntegrityError as exc:
            session.rollback()
            if not is_idempotency_unique_violation(exc):
                raise
            replayed = _replay_idempotent_order(session, command)
            if isinstance(replayed, PlaceOrderSuccess):
                return _order_response(replayed)
            if isinstance(replayed, OrderPlacementError):
                return JSONResponse(
                    status_code=_error_status(replayed.code),
                    content=OrderPlacementErrorResponse(
                        code=replayed.code.value,
                        message=replayed.message,
                    ).model_dump(mode="json"),
                )
            raise
    return _order_response(result)


@router.post(
    "/{order_id}/cancel",
    response_model=PlaceOrderResponse,
    responses={404: {"model": OrderPlacementErrorResponse}},
)
def post_cancel_order(
    order_id: uuid.UUID,
    session: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> PlaceOrderResponse | JSONResponse:
    sweep_stale_reservations(session, worker_id="order-cancel", record=False)
    session.commit()
    lifecycle = SqlOrderLifecycleService(session)
    record = lifecycle.cancel_order(buyer_user_id=principal.user_id, order_id=order_id)
    if record is None:
        session.rollback()
        return JSONResponse(
            status_code=404,
            content=OrderPlacementErrorResponse(
                code="not_found",
                message="Order not found or cannot be cancelled.",
            ).model_dump(),
        )
    session.commit()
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
        idempotent_replay=True,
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


def _business_names(session: Session, records) -> dict[str, str]:
    """Shop names for the business stable ids in these orders (one query)."""
    ids: dict[uuid.UUID, str] = {}
    for record in records:
        for line in record.lines:
            application_id = application_id_from_stable_id(line.business_stable_id)
            if application_id is not None:
                ids[application_id] = line.business_stable_id
    if not ids:
        return {}
    rows = session.query(
        BusinessOnboardingApplication.id,
        BusinessOnboardingApplication.trade_display_name,
        BusinessOnboardingApplication.legal_business_name,
    ).filter(BusinessOnboardingApplication.id.in_(list(ids)))
    names: dict[str, str] = {}
    for application_id, trade_name, legal_name in rows:
        name = trade_name or legal_name
        if name:
            names[ids[application_id]] = name
    return names


def _branches_by_id(session: Session, records) -> dict[uuid.UUID, BusinessBranch]:
    ids = {record.branch_id for record in records if record.branch_id is not None}
    if not ids:
        return {}
    rows = session.query(BusinessBranch).filter(BusinessBranch.id.in_(ids))
    return {row.id: row for row in rows}


def _online_providers(
    session: Session, settings: Settings, record
) -> list[OnlinePaymentProvider]:
    if not settings.online_payments_enabled:
        return []
    order = session.get(ConsumerOrder, record.order_id)
    return [] if order is None else list(payment_options(session, settings, order))


def _buyer_order_view(
    record,
    names: dict[str, str],
    branches: dict[uuid.UUID, BusinessBranch],
    online: list[OnlinePaymentProvider],
    rating: int | None,
) -> BuyerOrderView:
    branch = branches.get(record.branch_id)
    business_ids = {line.business_stable_id for line in record.lines}
    display_name = None
    if len(business_ids) == 1:
        display_name = names.get(next(iter(business_ids)))
    return BuyerOrderView(
        order_id=record.order_id,
        status=record.status,
        payment_status=record.payment_status,
        fulfillment_status=record.fulfillment_status,
        currency_code=record.currency_code,
        subtotal_minor=record.subtotal_minor,
        discount_minor=record.discount_minor,
        delivery_fee_minor=record.delivery_fee_minor,
        total_minor=record.total_minor,
        business_display_name=display_name,
        branch_name=branch.name if branch else None,
        branch_address=f"{branch.city}, {branch.address_text}" if branch else None,
        fulfillment_type=record.fulfillment_type,
        delivery_address=record.delivery_address,
        payment_method=record.payment_method,
        online_payment_providers=online,
        can_review=rating is None
        and len(business_ids) == 1
        and is_received(record.status.value, record.fulfillment_status.value),
        my_rating=rating,
        created_at=record.created_at,
        updated_at=record.updated_at,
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


@router.get("", response_model=BuyerOrderListResponse)
def get_my_orders(
    limit: int = Query(default=50, ge=1, le=BUYER_ORDER_LIST_MAX),
    settings: Settings = Depends(get_settings),
    session: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> BuyerOrderListResponse:
    """The signed-in buyer's orders, newest first.

    Stale holds are expired first, so an order no shop answered in time
    shows as ``expired`` rather than waiting forever.
    """
    sweep_stale_reservations(session, worker_id="buyer-order-list", record=False)
    session.commit()
    records = SqlOrderLifecycleService(session).list_buyer_orders(
        buyer_user_id=principal.user_id,
        limit=limit,
    )
    names = _business_names(session, records)
    branches = _branches_by_id(session, records)
    ratings = ratings_by_order(session, [record.order_id for record in records])
    return BuyerOrderListResponse(
        orders=[
            _buyer_order_view(
                r,
                names,
                branches,
                _online_providers(session, settings, r),
                ratings.get(r.order_id),
            )
            for r in records
        ]
    )


@router.get(
    "/{order_id}",
    response_model=BuyerOrderView,
    responses={404: {"model": OrderPlacementErrorResponse}},
)
def get_my_order(
    order_id: uuid.UUID,
    settings: Settings = Depends(get_settings),
    session: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> BuyerOrderView | JSONResponse:
    """One of the buyer's own orders; another buyer's order is reported as not found."""
    sweep_stale_reservations(session, worker_id="buyer-order-detail", record=False)
    session.commit()
    record = SqlOrderLifecycleService(session).get_buyer_order(
        buyer_user_id=principal.user_id,
        order_id=order_id,
    )
    if record is None:
        return JSONResponse(
            status_code=404,
            content=OrderPlacementErrorResponse(
                code="not_found",
                message="Order not found.",
            ).model_dump(),
        )
    return _buyer_order_view(
        record,
        _business_names(session, [record]),
        _branches_by_id(session, [record]),
        _online_providers(session, settings, record),
        ratings_by_order(session, [record.order_id]).get(record.order_id),
    )
