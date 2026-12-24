"""SQLAlchemy persistence for orders, idempotency and reservations."""

from __future__ import annotations

import uuid
from dataclasses import dataclass
from datetime import UTC, datetime
from enum import StrEnum

from sqlalchemy import func, select, update
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.domain.business_staff import BusinessPermission
from app.services.business_profile.access import BusinessAccess, application_access
from app.services.checkout.sql_inventory import (
    consume_reservation_stock,
    release_reservation_stock,
)
from app.domain.notifications import NotificationKind
from app.services.notifications.order_notifications import (
    notify_business_team,
    notify_buyer,
)
from app.services.online_payments.payments import release_expired_payment
from app.services.search_discovery.stable_ids import stable_id_for_application

from app.db.models.consumer_orders import (
    ConsumerOrder,
    ConsumerOrderItem,
    ConsumerOrderStatusEvent,
    InventoryReservation,
    OrderIdempotencyRecord,
)
from app.domain.checkout_fulfillment import CheckoutFulfillmentType
from app.domain.inventory_reservation import (
    INVENTORY_RESERVATION_TTL,
    InventoryReservationStatus,
)
from app.domain.order_lifecycle import (
    NEW_BUYER_OPEN_ORDERS_MAX,
    ConsumerOrderFulfillmentStatus,
    ConsumerOrderPaymentMethod,
    ConsumerOrderPaymentStatus,
    ConsumerOrderStatus,
)
from app.services.checkout.order_placement_store import (
    ConsumerOrderRecord,
    IdempotencyRecord,
    IdempotencyScope,
    OrderLineSnapshot,
)


def _to_record(order: ConsumerOrder) -> ConsumerOrderRecord:
    return ConsumerOrderRecord(
        order_id=order.id,
        buyer_user_id=order.buyer_user_id,
        status=ConsumerOrderStatus(order.status),
        payment_status=ConsumerOrderPaymentStatus(order.payment_status),
        fulfillment_status=ConsumerOrderFulfillmentStatus(order.fulfillment_status),
        currency_code=order.currency_code,
        subtotal_minor=order.subtotal_minor,
        discount_minor=order.discount_minor,
        delivery_fee_minor=order.delivery_fee_minor,
        total_minor=order.total_minor,
        checkout_correlation_id=order.checkout_correlation_id,
        checkout_quote_id=order.checkout_quote_id,
        branch_id=order.branch_id,
        fulfillment_type=CheckoutFulfillmentType(order.fulfillment_type),
        delivery_address=order.delivery_address,
        delivery_distance_m=order.delivery_distance_m,
        payment_method=ConsumerOrderPaymentMethod(order.payment_method),
        cash_collected_at=order.cash_collected_at,
        idempotency_key=order.idempotency_key,
        lines=[
            OrderLineSnapshot(
                business_stable_id=item.business_stable_id,
                catalog_item_stable_id=item.catalog_item_stable_id,
                title_snapshot=item.title_snapshot,
                quantity=item.quantity,
                unit_price_minor=item.unit_price_minor,
                line_subtotal_minor=item.line_subtotal_minor,
                currency_code=item.currency_code,
            )
            for item in order.items
        ],
        reservation_ids=[res.id for res in order.reservations],
        created_at=order.created_at,
        updated_at=order.updated_at,
    )


class SqlAlchemyOrderPlacementStore:
    def __init__(self, session: Session) -> None:
        self._session = session

    def get_idempotency(self, scope: IdempotencyScope) -> IdempotencyRecord | None:
        row = self._session.scalar(
            select(OrderIdempotencyRecord).where(
                OrderIdempotencyRecord.buyer_user_id == scope.buyer_user_id,
                OrderIdempotencyRecord.operation == scope.operation,
                OrderIdempotencyRecord.idempotency_key == scope.idempotency_key,
            )
        )
        if row is None:
            return None
        return IdempotencyRecord(
            scope=scope,
            request_fingerprint=row.request_fingerprint,
            order_id=row.order_id,
        )

    def get_order(self, order_id: uuid.UUID) -> ConsumerOrderRecord | None:
        order = self._session.get(ConsumerOrder, order_id)
        if order is None:
            return None
        return _to_record(order)

    def save_order(self, order: ConsumerOrderRecord) -> None:
        self.persist_new_order(order)

    def save_idempotency(self, record: IdempotencyRecord) -> None:
        self._session.add(
            OrderIdempotencyRecord(
                buyer_user_id=record.scope.buyer_user_id,
                operation=record.scope.operation,
                idempotency_key=record.scope.idempotency_key,
                request_fingerprint=record.request_fingerprint,
                order_id=record.order_id,
            )
        )

    def persist_new_order(self, order: ConsumerOrderRecord) -> None:
        row = ConsumerOrder(
            id=order.order_id,
            buyer_user_id=order.buyer_user_id,
            checkout_correlation_id=order.checkout_correlation_id,
            checkout_quote_id=order.checkout_quote_id,
            idempotency_key=order.idempotency_key,
            branch_id=order.branch_id,
            fulfillment_type=order.fulfillment_type.value,
            delivery_address=order.delivery_address,
            delivery_distance_m=order.delivery_distance_m,
            payment_method=order.payment_method.value,
            status=order.status.value,
            payment_status=order.payment_status.value,
            fulfillment_status=order.fulfillment_status.value,
            currency_code=order.currency_code,
            subtotal_minor=order.subtotal_minor,
            discount_minor=order.discount_minor,
            delivery_fee_minor=order.delivery_fee_minor,
            total_minor=order.total_minor,
        )
        row.items = [
            ConsumerOrderItem(
                business_stable_id=line.business_stable_id,
                catalog_item_stable_id=line.catalog_item_stable_id,
                title_snapshot=line.title_snapshot,
                quantity=line.quantity,
                unit_price_minor=line.unit_price_minor,
                line_subtotal_minor=line.line_subtotal_minor,
                currency_code=line.currency_code,
            )
            for line in order.lines
        ]
        row.status_events = [
            ConsumerOrderStatusEvent(
                from_status=None,
                to_status=order.status.value,
                reason="placed",
            )
        ]
        hold_until = datetime.now(UTC) + INVENTORY_RESERVATION_TTL
        row.reservations = [
            InventoryReservation(
                id=res_id,
                business_stable_id=line.business_stable_id,
                catalog_item_stable_id=line.catalog_item_stable_id,
                quantity=line.quantity,
                status=InventoryReservationStatus.HELD.value,
                expires_at=hold_until,
            )
            for res_id, line in zip(order.reservation_ids, order.lines, strict=True)
        ]
        self._session.add(row)
        notify_business_team(
            self._session,
            branch_id=order.branch_id,
            kind=NotificationKind.ORDER_PLACED,
            order_id=order.order_id,
            business_stable_ids=[line.business_stable_id for line in order.lines],
            total_minor=order.total_minor,
            currency_code=order.currency_code,
        )

    def try_save_idempotency(self, record: IdempotencyRecord) -> bool:
        try:
            self.save_idempotency(record)
            self._session.flush()
            return True
        except IntegrityError:
            self._session.rollback()
            return False


def is_idempotency_unique_violation(exc: IntegrityError) -> bool:
    """True when the failure is the buyer/operation/key unique constraint."""
    orig = getattr(exc, "orig", None)
    diag = getattr(orig, "diag", None)
    constraint = getattr(diag, "constraint_name", None)
    if constraint == "uq_order_idempotency_buyer_operation_key":
        return True
    text = str(orig if orig is not None else exc).lower()
    return "unique" in text and "order_idempotency" in text


class OrderRejectionOutcome(StrEnum):
    REJECTED = "rejected"
    REPLAY = "replay"
    NOT_FOUND = "not_found"
    INVALID_TRANSITION = "invalid_transition"
    RELEASE_FAILED = "release_failed"


@dataclass(frozen=True, slots=True)
class OrderRejectionResult:
    outcome: OrderRejectionOutcome
    record: ConsumerOrderRecord | None = None


class OrderAcceptanceOutcome(StrEnum):
    ACCEPTED = "accepted"
    REPLAY = "replay"
    NOT_FOUND = "not_found"
    INVALID_TRANSITION = "invalid_transition"
    CONSUME_FAILED = "consume_failed"


@dataclass(frozen=True, slots=True)
class OrderAcceptanceResult:
    outcome: OrderAcceptanceOutcome
    record: ConsumerOrderRecord | None = None


class CashCollectionOutcome(StrEnum):
    COLLECTED = "collected"
    REPLAY = "replay"
    NOT_FOUND = "not_found"
    INVALID_TRANSITION = "invalid_transition"


@dataclass(frozen=True, slots=True)
class CashCollectionResult:
    outcome: CashCollectionOutcome
    record: ConsumerOrderRecord | None = None


class FulfillmentUpdateOutcome(StrEnum):
    UPDATED = "updated"
    REPLAY = "replay"
    NOT_FOUND = "not_found"
    INVALID_TRANSITION = "invalid_transition"


@dataclass(frozen=True, slots=True)
class FulfillmentUpdateResult:
    outcome: FulfillmentUpdateOutcome
    record: ConsumerOrderRecord | None = None


# Steps a shop may set by hand, and the steps each may follow. An order can be
# handed over without first being marked ready (the buyer was already there).
_FULFILLMENT_FROM: dict[ConsumerOrderFulfillmentStatus, frozenset[ConsumerOrderFulfillmentStatus]] = {
    ConsumerOrderFulfillmentStatus.READY: frozenset(
        {
            ConsumerOrderFulfillmentStatus.NOT_STARTED,
            ConsumerOrderFulfillmentStatus.IN_PROGRESS,
        }
    ),
    # Only for orders the shop brings to the buyer.
    ConsumerOrderFulfillmentStatus.OUT_FOR_DELIVERY: frozenset(
        {
            ConsumerOrderFulfillmentStatus.NOT_STARTED,
            ConsumerOrderFulfillmentStatus.IN_PROGRESS,
            ConsumerOrderFulfillmentStatus.READY,
        }
    ),
    ConsumerOrderFulfillmentStatus.FULFILLED: frozenset(
        {
            ConsumerOrderFulfillmentStatus.NOT_STARTED,
            ConsumerOrderFulfillmentStatus.IN_PROGRESS,
            ConsumerOrderFulfillmentStatus.READY,
            ConsumerOrderFulfillmentStatus.OUT_FOR_DELIVERY,
        }
    ),
}

_FULFILLMENT_NOTICE = {
    ConsumerOrderFulfillmentStatus.READY: NotificationKind.ORDER_READY,
    ConsumerOrderFulfillmentStatus.OUT_FOR_DELIVERY: NotificationKind.ORDER_OUT_FOR_DELIVERY,
    ConsumerOrderFulfillmentStatus.FULFILLED: NotificationKind.ORDER_FULFILLED,
}

FULFILLMENT_TARGETS: tuple[ConsumerOrderFulfillmentStatus, ...] = tuple(_FULFILLMENT_FROM)

BUSINESS_ORDER_LIST_MAX = 100
BUYER_ORDER_LIST_MAX = 100


class SqlOrderLifecycleService:
    """Order transitions and lists.

    In the business methods ``owner_user_id`` is the signed-in caller: the
    owner, or a staff member whose branches cover the order.
    """

    def __init__(self, session: Session) -> None:
        self._session = session

    def _notify(self, order: ConsumerOrder, kind: NotificationKind) -> None:
        facts = {
            "kind": kind,
            "order_id": order.id,
            "business_stable_ids": [item.business_stable_id for item in order.items],
            "total_minor": order.total_minor,
            "currency_code": order.currency_code,
        }
        if kind == NotificationKind.ORDER_CANCELLED:
            notify_business_team(self._session, branch_id=order.branch_id, **facts)
        else:
            notify_buyer(self._session, buyer_user_id=order.buyer_user_id, **facts)

    def _load_order(self, order_id: uuid.UUID) -> ConsumerOrder | None:
        """Read the current order row. PostgreSQL locks it before any transition.

        Lock order matches payment creation: the order row first, then
        reservations, inventory, or wallets.
        """
        statement = (
            select(ConsumerOrder)
            .where(ConsumerOrder.id == order_id)
            .execution_options(populate_existing=True)
        )
        if self._session.get_bind().dialect.name == "postgresql":
            statement = statement.with_for_update()
        return self._session.scalar(statement)

    def _claim_transition(
        self,
        order: ConsumerOrder,
        *,
        current: ConsumerOrderStatus,
        target: ConsumerOrderStatus,
        moment: datetime,
    ) -> bool:
        """Move the order only if its stored status is still ``current``.

        A concurrent transition that committed first leaves no matching row,
        so the late request cannot overwrite a terminal status.
        """
        claimed = self._session.execute(
            update(ConsumerOrder)
            .where(ConsumerOrder.id == order.id, ConsumerOrder.status == current.value)
            .values(status=target.value, updated_at=moment)
            .execution_options(synchronize_session=False)
        )
        if claimed.rowcount != 1:
            return False
        self._session.refresh(order, attribute_names=["status", "updated_at"])
        return True

    def cancel_order(
        self,
        *,
        buyer_user_id: uuid.UUID,
        order_id: uuid.UUID,
        reason: str = "buyer_cancelled",
    ) -> ConsumerOrderRecord | None:
        """Move an order to ``cancelled`` and release its held stock once.

        The status change and each reservation release are conditional. A
        request that lost a race to another transition changes nothing.
        """
        order = self._load_order(order_id)
        if order is None or order.buyer_user_id != buyer_user_id:
            return None
        current = ConsumerOrderStatus(order.status)
        if current == ConsumerOrderStatus.CANCELLED:
            return _to_record(order)
        from app.domain.order_transitions import can_transition

        if not can_transition(current, ConsumerOrderStatus.CANCELLED):
            return None
        now = datetime.now(UTC)
        savepoint = self._session.begin_nested()
        if not self._claim_transition(
            order,
            current=current,
            target=ConsumerOrderStatus.CANCELLED,
            moment=now,
        ):
            savepoint.rollback()
            latest = self._load_order(order_id)
            if latest is not None and latest.status == ConsumerOrderStatus.CANCELLED.value:
                return _to_record(latest)
            return None
        if not self._release_held_reservations(order, now):
            if savepoint.is_active:
                savepoint.rollback()
            return None
        order.status_events.append(
            ConsumerOrderStatusEvent(
                from_status=current.value,
                to_status=ConsumerOrderStatus.CANCELLED.value,
                reason=reason,
            )
        )
        self._notify(order, NotificationKind.ORDER_CANCELLED)
        self._session.flush()
        savepoint.commit()
        return _to_record(order)

    def reject_order(
        self,
        *,
        owner_user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        order_id: uuid.UUID,
        reason: str = "business_rejected",
    ) -> OrderRejectionResult:
        """Move ``pending_acceptance`` to ``rejected`` and release held stock.

        Already-rejected orders return the current record and do not release
        again. The caller commits a success and rolls back every other outcome.
        """
        order = self._load_business_order(owner_user_id, business_application_id, order_id)
        if order is None:
            return OrderRejectionResult(outcome=OrderRejectionOutcome.NOT_FOUND)
        current = ConsumerOrderStatus(order.status)
        if current == ConsumerOrderStatus.REJECTED:
            return OrderRejectionResult(
                outcome=OrderRejectionOutcome.REPLAY,
                record=_to_record(order),
            )
        from app.domain.order_transitions import can_transition

        if not can_transition(current, ConsumerOrderStatus.REJECTED):
            return OrderRejectionResult(outcome=OrderRejectionOutcome.INVALID_TRANSITION)
        now = datetime.now(UTC)
        cleaned = reason.strip() or "business_rejected"
        savepoint = self._session.begin_nested()
        if not self._claim_transition(
            order,
            current=current,
            target=ConsumerOrderStatus.REJECTED,
            moment=now,
        ):
            savepoint.rollback()
            latest = self._load_order(order_id)
            if latest is not None and latest.status == ConsumerOrderStatus.REJECTED.value:
                return OrderRejectionResult(
                    outcome=OrderRejectionOutcome.REPLAY,
                    record=_to_record(latest),
                )
            return OrderRejectionResult(outcome=OrderRejectionOutcome.INVALID_TRANSITION)
        if not self._release_held_reservations(order, now):
            if savepoint.is_active:
                savepoint.rollback()
            return OrderRejectionResult(outcome=OrderRejectionOutcome.RELEASE_FAILED)
        order.status_events.append(
            ConsumerOrderStatusEvent(
                from_status=current.value,
                to_status=ConsumerOrderStatus.REJECTED.value,
                reason=cleaned[:256],
            )
        )
        self._notify(order, NotificationKind.ORDER_REJECTED)
        self._session.flush()
        savepoint.commit()
        return OrderRejectionResult(
            outcome=OrderRejectionOutcome.REJECTED,
            record=_to_record(order),
        )

    def _orders_access(
        self,
        user_id: uuid.UUID,
        business_application_id: uuid.UUID,
    ) -> BusinessAccess | None:
        access = application_access(
            self._session, user_id=user_id, application_id=business_application_id
        )
        if access is None or not access.can(BusinessPermission.ORDERS):
            return None
        return access

    def _load_business_order(
        self,
        user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        order_id: uuid.UUID,
    ) -> ConsumerOrder | None:
        """The order, if it is only this business's and the caller may handle it."""
        access = self._orders_access(user_id, business_application_id)
        if access is None:
            return None
        order = self._load_order(order_id)
        if order is None or not order.items:
            return None
        expected_business = stable_id_for_application(business_application_id)
        if any(item.business_stable_id != expected_business for item in order.items):
            return None
        return order if access.covers_branch(order.branch_id) else None

    def list_business_orders(
        self,
        *,
        owner_user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        limit: int = 50,
    ) -> list[ConsumerOrderRecord] | None:
        """Newest orders that contain this business's items. None without access.

        Staff limited to some branches get only the orders of those branches.
        """
        access = self._orders_access(owner_user_id, business_application_id)
        if access is None:
            return None
        business_stable_id = stable_id_for_application(business_application_id)
        order_ids = (
            select(ConsumerOrderItem.order_id)
            .where(ConsumerOrderItem.business_stable_id == business_stable_id)
            .distinct()
        )
        bounded = max(1, min(limit, BUSINESS_ORDER_LIST_MAX))
        query = select(ConsumerOrder).where(ConsumerOrder.id.in_(order_ids))
        if access.branch_ids is not None:
            query = query.where(ConsumerOrder.branch_id.in_(access.branch_ids))
        orders = self._session.scalars(
            query.order_by(ConsumerOrder.created_at.desc(), ConsumerOrder.id)
            .limit(bounded)
        ).all()
        return [_to_record(order) for order in orders]

    def list_buyer_orders(
        self,
        *,
        buyer_user_id: uuid.UUID,
        limit: int = 50,
    ) -> list[ConsumerOrderRecord]:
        """The buyer's own orders, newest first."""
        bounded = max(1, min(limit, BUYER_ORDER_LIST_MAX))
        orders = self._session.scalars(
            select(ConsumerOrder)
            .where(ConsumerOrder.buyer_user_id == buyer_user_id)
            .order_by(ConsumerOrder.created_at.desc(), ConsumerOrder.id)
            .limit(bounded)
        ).all()
        return [_to_record(order) for order in orders]

    def get_buyer_order(
        self,
        *,
        buyer_user_id: uuid.UUID,
        order_id: uuid.UUID,
    ) -> ConsumerOrderRecord | None:
        """One order, only if it belongs to this buyer."""
        order = self._session.get(ConsumerOrder, order_id)
        if order is None or order.buyer_user_id != buyer_user_id:
            return None
        return _to_record(order)

    def accept_order(
        self,
        *,
        owner_user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        order_id: uuid.UUID,
    ) -> OrderAcceptanceResult:
        """Move ``pending_acceptance`` to ``accepted`` and consume held stock.

        Held units leave both ``reserved_quantity`` and ``quantity_on_hand``.
        Already-accepted orders return the current record without consuming
        again. The caller commits a success and rolls back every other outcome.
        """
        order = self._load_business_order(owner_user_id, business_application_id, order_id)
        if order is None:
            return OrderAcceptanceResult(outcome=OrderAcceptanceOutcome.NOT_FOUND)
        current = ConsumerOrderStatus(order.status)
        if current == ConsumerOrderStatus.ACCEPTED:
            return OrderAcceptanceResult(
                outcome=OrderAcceptanceOutcome.REPLAY,
                record=_to_record(order),
            )
        from app.domain.order_transitions import can_transition

        if not can_transition(current, ConsumerOrderStatus.ACCEPTED):
            return OrderAcceptanceResult(outcome=OrderAcceptanceOutcome.INVALID_TRANSITION)
        now = datetime.now(UTC)
        savepoint = self._session.begin_nested()
        if not self._claim_transition(
            order,
            current=current,
            target=ConsumerOrderStatus.ACCEPTED,
            moment=now,
        ):
            savepoint.rollback()
            latest = self._load_order(order_id)
            if latest is not None and latest.status == ConsumerOrderStatus.ACCEPTED.value:
                return OrderAcceptanceResult(
                    outcome=OrderAcceptanceOutcome.REPLAY,
                    record=_to_record(latest),
                )
            return OrderAcceptanceResult(outcome=OrderAcceptanceOutcome.INVALID_TRANSITION)
        if not self._consume_held_reservations(order, now):
            if savepoint.is_active:
                savepoint.rollback()
            return OrderAcceptanceResult(outcome=OrderAcceptanceOutcome.CONSUME_FAILED)
        order.status_events.append(
            ConsumerOrderStatusEvent(
                from_status=current.value,
                to_status=ConsumerOrderStatus.ACCEPTED.value,
                reason="business_accepted",
            )
        )
        self._notify(order, NotificationKind.ORDER_ACCEPTED)
        self._session.flush()
        savepoint.commit()
        return OrderAcceptanceResult(
            outcome=OrderAcceptanceOutcome.ACCEPTED,
            record=_to_record(order),
        )

    def update_fulfillment(
        self,
        *,
        owner_user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        order_id: uuid.UUID,
        target: ConsumerOrderFulfillmentStatus,
    ) -> FulfillmentUpdateResult:
        """Move an accepted order to its next step and tell the buyer.

        Only the order's business may do this, and only after the
        order was accepted. Steps never go backwards. Repeating the current
        step returns the record without a second notification. The caller
        commits a success and rolls back every other outcome. ``ready`` is
        announced only for pickup, because it asks the buyer to come.
        """
        allowed_from = _FULFILLMENT_FROM.get(target)
        if allowed_from is None:
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.INVALID_TRANSITION)
        order = self._load_business_order(owner_user_id, business_application_id, order_id)
        if order is None:
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.NOT_FOUND)
        if order.status != ConsumerOrderStatus.ACCEPTED.value:
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.INVALID_TRANSITION)
        current = ConsumerOrderFulfillmentStatus(order.fulfillment_status)
        if current == target:
            return FulfillmentUpdateResult(
                outcome=FulfillmentUpdateOutcome.REPLAY,
                record=_to_record(order),
            )
        pickup = order.fulfillment_type == CheckoutFulfillmentType.PICKUP.value
        if target == ConsumerOrderFulfillmentStatus.OUT_FOR_DELIVERY and pickup:
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.INVALID_TRANSITION)
        if current not in allowed_from:
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.INVALID_TRANSITION)
        now = datetime.now(UTC)
        savepoint = self._session.begin_nested()
        claimed = self._session.execute(
            update(ConsumerOrder)
            .where(
                ConsumerOrder.id == order.id,
                ConsumerOrder.status == ConsumerOrderStatus.ACCEPTED.value,
                ConsumerOrder.fulfillment_status == current.value,
            )
            .values(fulfillment_status=target.value, updated_at=now)
            .execution_options(synchronize_session=False)
        )
        if claimed.rowcount != 1:
            savepoint.rollback()
            latest = self._load_order(order_id)
            if latest is not None and latest.fulfillment_status == target.value:
                return FulfillmentUpdateResult(
                    outcome=FulfillmentUpdateOutcome.REPLAY,
                    record=_to_record(latest),
                )
            return FulfillmentUpdateResult(outcome=FulfillmentUpdateOutcome.INVALID_TRANSITION)
        self._session.refresh(order, attribute_names=["fulfillment_status", "updated_at"])
        order.status_events.append(
            ConsumerOrderStatusEvent(
                from_status=order.status,
                to_status=order.status,
                reason=f"fulfillment_{target.value}",
            )
        )
        if pickup or target != ConsumerOrderFulfillmentStatus.READY:
            self._notify(order, _FULFILLMENT_NOTICE[target])
        self._session.flush()
        savepoint.commit()
        return FulfillmentUpdateResult(
            outcome=FulfillmentUpdateOutcome.UPDATED,
            record=_to_record(order),
        )

    def collect_cash(
        self,
        *,
        actor_user_id: uuid.UUID,
        business_application_id: uuid.UUID,
        order_id: uuid.UUID,
    ) -> CashCollectionResult:
        """Record that the shop got the buyer's cash for an accepted order.

        Nothing is charged here. The caller commits a success and rolls back
        every other outcome.
        """
        order = self._load_business_order(actor_user_id, business_application_id, order_id)
        if order is None:
            return CashCollectionResult(outcome=CashCollectionOutcome.NOT_FOUND)
        if order.cash_collected_at is not None:
            return CashCollectionResult(CashCollectionOutcome.REPLAY, _to_record(order))
        now = datetime.now(UTC)
        release_expired_payment(self._session, order.id, now)
        # Conditional, so a payment that started meanwhile is not overwritten.
        claimed = self._session.execute(
            update(ConsumerOrder)
            .where(
                ConsumerOrder.id == order.id,
                ConsumerOrder.status == ConsumerOrderStatus.ACCEPTED.value,
                ConsumerOrder.payment_method == ConsumerOrderPaymentMethod.CASH.value,
                ConsumerOrder.payment_status == ConsumerOrderPaymentStatus.UNPAID.value,
            )
            .values(
                payment_status=ConsumerOrderPaymentStatus.PAID.value,
                cash_collected_at=now,
                cash_collected_by_user_id=actor_user_id,
                updated_at=now,
            )
            .execution_options(synchronize_session=False)
        )
        self._session.refresh(order)
        if claimed.rowcount != 1:
            if order.cash_collected_at is not None:
                return CashCollectionResult(CashCollectionOutcome.REPLAY, _to_record(order))
            return CashCollectionResult(outcome=CashCollectionOutcome.INVALID_TRANSITION)
        return CashCollectionResult(CashCollectionOutcome.COLLECTED, _to_record(order))

    def too_many_open_orders(self, buyer_user_id: uuid.UUID) -> bool:
        """True for a new buyer whose open cash orders have reached the limit.

        A buyer who has received an order before is not limited.
        """
        fulfilled = ConsumerOrderFulfillmentStatus.FULFILLED.value
        own = ConsumerOrder.buyer_user_id == buyer_user_id
        received = self._session.scalar(
            select(ConsumerOrder.id).where(own, ConsumerOrder.fulfillment_status == fulfilled).limit(1)
        )
        if received is not None:
            return False
        open_orders = self._session.scalar(
            select(func.count())
            .select_from(ConsumerOrder)
            .where(
                own,
                ConsumerOrder.status.in_(
                    (
                        ConsumerOrderStatus.PENDING_ACCEPTANCE.value,
                        ConsumerOrderStatus.ACCEPTED.value,
                    )
                ),
            )
        )
        return (open_orders or 0) >= NEW_BUYER_OPEN_ORDERS_MAX

    def _consume_held_reservations(self, order: ConsumerOrder, moment: datetime) -> bool:
        held_ids = [
            reservation.id
            for reservation in order.reservations
            if reservation.status == InventoryReservationStatus.HELD.value
        ]
        for reservation_id in held_ids:
            try:
                with self._session.begin_nested():
                    claimed = self._session.execute(
                        update(InventoryReservation)
                        .where(
                            InventoryReservation.id == reservation_id,
                            InventoryReservation.status == InventoryReservationStatus.HELD.value,
                        )
                        .values(
                            status=InventoryReservationStatus.CONSUMED.value,
                            updated_at=moment,
                        ),
                        execution_options={"synchronize_session": False},
                    )
                    if claimed.rowcount != 1:
                        raise _ReservationReleaseFailed
                    row = self._session.get(InventoryReservation, reservation_id)
                    if row is None:
                        raise _ReservationReleaseFailed
                    self._session.refresh(row)
                    consumed = consume_reservation_stock(
                        self._session,
                        business_stable_id=row.business_stable_id,
                        catalog_item_stable_id=row.catalog_item_stable_id,
                        quantity=row.quantity,
                    )
                    if not consumed:
                        raise _ReservationReleaseFailed
            except _ReservationReleaseFailed:
                self._session.expire_all()
                return False
        return True

    def _release_held_reservations(self, order: ConsumerOrder, moment: datetime) -> bool:
        held_ids = [
            reservation.id
            for reservation in order.reservations
            if reservation.status == InventoryReservationStatus.HELD.value
        ]
        for reservation_id in held_ids:
            try:
                with self._session.begin_nested():
                    claimed = self._session.execute(
                        update(InventoryReservation)
                        .where(
                            InventoryReservation.id == reservation_id,
                            InventoryReservation.status == InventoryReservationStatus.HELD.value,
                        )
                        .values(
                            status=InventoryReservationStatus.RELEASED.value,
                            updated_at=moment,
                        ),
                        execution_options={"synchronize_session": False},
                    )
                    if claimed.rowcount != 1:
                        raise _ReservationReleaseFailed
                    row = self._session.get(InventoryReservation, reservation_id)
                    if row is None:
                        raise _ReservationReleaseFailed
                    self._session.refresh(row)
                    restored = release_reservation_stock(
                        self._session,
                        business_stable_id=row.business_stable_id,
                        catalog_item_stable_id=row.catalog_item_stable_id,
                        quantity=row.quantity,
                    )
                    if not restored:
                        raise _ReservationReleaseFailed
            except _ReservationReleaseFailed:
                self._session.expire_all()
                return False
        return True

    def expire_stale_reservations(self, *, now: datetime | None = None) -> int:
        """Free stock for holds whose ``expires_at`` has passed.

        Each hold is claimed with a conditional status update before stock is
        released, inside a savepoint. A second worker sees no ``held`` row and
        does not release again. A failed release rolls that savepoint back, so
        the hold stays ``held`` for the next attempt.

        Order status changes only where ``pending_acceptance`` may already move
        to ``expired``. Accepted and other states keep their hold.
        """
        moment = now or datetime.now(UTC)
        if moment.tzinfo is None:
            moment = moment.replace(tzinfo=UTC)
        candidate_ids = list(
            self._session.scalars(
                select(InventoryReservation.id)
                .where(
                    InventoryReservation.status == InventoryReservationStatus.HELD.value,
                    InventoryReservation.expires_at.is_not(None),
                    InventoryReservation.expires_at <= moment,
                )
                .limit(50)
            )
        )
        updated = 0
        for reservation_id in candidate_ids:
            if self._expire_one(reservation_id, moment):
                updated += 1
        return updated

    def _expire_one(self, reservation_id: uuid.UUID, moment: datetime) -> bool:
        """Expire one hold and, if the order still waits for acceptance, the order.

        On PostgreSQL the order row is locked before the hold is claimed,
        matching the order-first lock order of reject, cancel, and payment.

        On SQLite the hold is claimed first. A savepoint that reads and then
        writes cannot upgrade its lock while another sweep holds the write
        lock; SQLite fails it at once with ``database is locked`` instead of
        waiting. Writing first takes the write lock (or waits for it), and the
        order is read after that.

        The order moves to ``expired`` only through a conditional update, so
        two sweeps over holds of one order write one status event.
        """
        expirable = {
            ConsumerOrderStatus.PENDING_ACCEPTANCE.value,
            ConsumerOrderStatus.EXPIRED.value,
        }
        preview = self._session.get(InventoryReservation, reservation_id)
        if preview is None or preview.status != InventoryReservationStatus.HELD.value:
            return False
        order_id = preview.order_id
        if preview.order is not None and preview.order.status not in expirable:
            return False
        lock_order_first = self._session.get_bind().dialect.name == "postgresql"
        try:
            with self._session.begin_nested():
                order: ConsumerOrder | None = None
                if lock_order_first and order_id is not None:
                    order = self._load_order(order_id)
                    if order is not None and order.status not in expirable:
                        return False
                claimed = self._session.execute(
                    update(InventoryReservation)
                    .where(
                        InventoryReservation.id == reservation_id,
                        InventoryReservation.status == InventoryReservationStatus.HELD.value,
                        InventoryReservation.expires_at.is_not(None),
                        InventoryReservation.expires_at <= moment,
                    )
                    .values(
                        status=InventoryReservationStatus.EXPIRED.value,
                        updated_at=moment,
                    ),
                    execution_options={"synchronize_session": False},
                )
                if claimed.rowcount != 1:
                    return False
                if not lock_order_first and order_id is not None:
                    order = self._load_order(order_id)
                    if order is not None and order.status not in expirable:
                        # Undo the claim; this hold belongs to an order that moved on.
                        raise _ReservationReleaseFailed
                self._session.expire(preview)
                row = self._session.get(InventoryReservation, reservation_id)
                if row is None:
                    return False
                restored = release_reservation_stock(
                    self._session,
                    business_stable_id=row.business_stable_id,
                    catalog_item_stable_id=row.catalog_item_stable_id,
                    quantity=row.quantity,
                )
                if not restored:
                    raise _ReservationReleaseFailed
                if (
                    order is not None
                    and order.status == ConsumerOrderStatus.PENDING_ACCEPTANCE.value
                    and self._claim_transition(
                        order,
                        current=ConsumerOrderStatus.PENDING_ACCEPTANCE,
                        target=ConsumerOrderStatus.EXPIRED,
                        moment=moment,
                    )
                ):
                    order.status_events.append(
                        ConsumerOrderStatusEvent(
                            from_status=ConsumerOrderStatus.PENDING_ACCEPTANCE.value,
                            to_status=ConsumerOrderStatus.EXPIRED.value,
                            reason="reservation_expired",
                        )
                    )
                    self._notify(order, NotificationKind.ORDER_EXPIRED)
        except _ReservationReleaseFailed:
            self._session.expire_all()
            return False
        return True


class _ReservationReleaseFailed(Exception):
    """Raised to roll back one reservation savepoint."""
