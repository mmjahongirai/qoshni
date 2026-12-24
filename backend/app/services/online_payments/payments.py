"""Rules both providers share: which order can be paid, and what a payment does.

An order can be paid online only after the shop accepted it, so a refusal
never leaves money to give back. The order row is always locked before its
payments. The caller commits.
"""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import select, update
from sqlalchemy.orm import Session

from app.db.models.business_profile import Business
from app.db.models.consumer_orders import ConsumerOrder, ConsumerOrderStatusEvent
from app.db.models.provider_payment import ProviderPayment
from app.domain.online_payment import (
    PENDING_PAYMENT_TTL,
    OnlinePaymentProvider,
    ProviderPaymentState,
)
from app.domain.order_lifecycle import (
    ConsumerOrderPaymentMethod,
    ConsumerOrderPaymentStatus,
    ConsumerOrderStatus,
)
from app.services.auth.time_utils import as_utc
from app.domain.payment_merchants import PaymentMerchant
from app.services.search_discovery.stable_ids import application_id_from_stable_id

CANCEL_REASON_TIMEOUT = 4


def order_business_id(session: Session, order: ConsumerOrder) -> uuid.UUID | None:
    """The one shop all lines belong to."""
    stable_ids = {item.business_stable_id for item in order.items}
    if len(stable_ids) != 1:
        return None
    application_id = application_id_from_stable_id(stable_ids.pop())
    if application_id is None:
        return None
    return session.scalar(select(Business.id).where(Business.application_id == application_id))


def lock_order(session: Session, order_id: uuid.UUID) -> ConsumerOrder | None:
    return session.scalar(
        select(ConsumerOrder)
        .where(ConsumerOrder.id == order_id)
        .with_for_update()
        .execution_options(populate_existing=True)
    )


def merchant_order(
    session: Session, merchant: PaymentMerchant, raw_order_id: object
) -> ConsumerOrder | None:
    """The locked order, if it is this merchant's to be paid for."""
    try:
        order_id = uuid.UUID(raw_order_id) if isinstance(raw_order_id, str) else None
    except ValueError:
        return None
    order = None if order_id is None else lock_order(session, order_id)
    if order is None or order_business_id(session, order) != merchant.business_id:
        return None
    return order


def is_payable(order: ConsumerOrder) -> bool:
    return (
        order.status == ConsumerOrderStatus.ACCEPTED.value
        and order.payment_status == ConsumerOrderPaymentStatus.UNPAID.value
        and order.currency_code == "UZS"
        and order.total_minor > 0
    )


def is_pending(order: ConsumerOrder) -> bool:
    return order.payment_status == ConsumerOrderPaymentStatus.PAYMENT_PENDING.value


def find_payment(
    session: Session, provider: OnlinePaymentProvider, merchant: PaymentMerchant, external_id: str
) -> ProviderPayment | None:
    """The payment with its order locked, if it was made to this merchant."""
    return lock_payment(
        session,
        select(ProviderPayment).where(
            ProviderPayment.provider == provider.value,
            ProviderPayment.external_id == external_id,
            ProviderPayment.merchant_ref == merchant.ref,
        ),
    )


def lock_payment(session: Session, query) -> ProviderPayment | None:
    payment = session.scalar(query)
    if payment is not None:
        lock_order(session, payment.order_id)
        session.refresh(payment)
    return payment


def _record(session: Session, order_id: uuid.UUID, status, method, now: datetime) -> None:
    session.execute(
        update(ConsumerOrder)
        .where(ConsumerOrder.id == order_id)
        .values(payment_status=status.value, payment_method=method, updated_at=now)
        .execution_options(synchronize_session=False)
    )
    order = lock_order(session, order_id)
    session.add(
        ConsumerOrderStatusEvent(
            order_id=order_id,
            from_status=order.status,
            to_status=order.status,
            reason=f"payment_{status.value}",
        )
    )


def begin(
    session: Session,
    order: ConsumerOrder,
    merchant: PaymentMerchant,
    *,
    external_id: str,
    provider_time_ms: int,
    now: datetime,
) -> ProviderPayment:
    """Keep a payable order for this payment."""
    payment = ProviderPayment(
        provider=merchant.provider,
        external_id=external_id,
        merchant_ref=merchant.ref,
        order_id=order.id,
        amount_minor=order.total_minor,
        state=ProviderPaymentState.CREATED.value,
        provider_time_ms=provider_time_ms,
        created_at=now,
    )
    session.add(payment)
    _record(
        session, order.id, ConsumerOrderPaymentStatus.PAYMENT_PENDING, merchant.provider, now
    )
    session.flush()
    return payment


def perform(session: Session, payment: ProviderPayment, now: datetime) -> None:
    payment.state = ProviderPaymentState.PERFORMED.value
    payment.performed_at = now
    _record(session, payment.order_id, ConsumerOrderPaymentStatus.PAID, payment.provider, now)
    session.flush()


def cancel(session: Session, payment: ProviderPayment, reason: int | None, now: datetime) -> None:
    """Undo an unfinished payment, or note that a finished one was given back."""
    refunded = payment.state == ProviderPaymentState.PERFORMED.value
    payment.state = (
        ProviderPaymentState.REFUNDED if refunded else ProviderPaymentState.CANCELLED
    ).value
    payment.cancel_reason = reason
    payment.cancelled_at = now
    if refunded:
        status, method = ConsumerOrderPaymentStatus.REFUNDED, payment.provider
    else:
        status, method = ConsumerOrderPaymentStatus.UNPAID, ConsumerOrderPaymentMethod.CASH.value
    _record(session, payment.order_id, status, method, now)
    session.flush()


def cancel_if_expired(session: Session, payment: ProviderPayment, now: datetime) -> bool:
    if (
        payment.state != ProviderPaymentState.CREATED.value
        or as_utc(payment.created_at) + PENDING_PAYMENT_TTL > now
    ):
        return False
    cancel(session, payment, CANCEL_REASON_TIMEOUT, now)
    return True


def release_expired_payment(session: Session, order_id: uuid.UUID, now: datetime) -> None:
    """Free an order whose online payment was started long ago and never finished."""
    payment = lock_payment(
        session,
        select(ProviderPayment).where(
            ProviderPayment.order_id == order_id,
            ProviderPayment.state == ProviderPaymentState.CREATED.value,
        ),
    )
    if payment is not None:
        cancel_if_expired(session, payment, now)
