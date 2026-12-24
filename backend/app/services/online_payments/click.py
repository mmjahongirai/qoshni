"""Click SHOP API: Prepare holds the order, Complete says how the payment ended.

https://docs.click.uz/shop-api/requests . Fields arrive as a form and are
signed with MD5, so they are checked exactly as they were sent.
"""

from __future__ import annotations

import hashlib
import hmac
import re
from collections.abc import Mapping
from datetime import datetime
from decimal import Decimal
from enum import IntEnum
from typing import Any

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.models.provider_payment import ProviderPayment
from app.domain.online_payment import OnlinePaymentProvider, ProviderPaymentState
from app.domain.order_lifecycle import ConsumerOrderPaymentStatus
from app.services.online_payments import payments
from app.domain.payment_merchants import PaymentMerchant

PREPARE = "0"
COMPLETE = "1"
_CLICK = OnlinePaymentProvider.CLICK
_AMOUNT = re.compile(r"[0-9]{1,15}(\.[0-9]{1,6})?")
_NUMBER = re.compile(r"[0-9]{1,18}")
_CODE = re.compile(r"-?[0-9]{1,9}")


class ClickError(IntEnum):
    SIGN = -1
    AMOUNT = -2
    ACTION = -3
    ALREADY_PAID = -4
    ORDER_NOT_FOUND = -5
    PAYMENT_NOT_FOUND = -6
    CANNOT_HOLD = -7
    BAD_REQUEST = -8
    CANCELLED = -9


_NOTES = {
    ClickError.SIGN: "SIGN CHECK FAILED!",
    ClickError.AMOUNT: "Incorrect parameter amount",
    ClickError.ACTION: "Action not found",
    ClickError.ALREADY_PAID: "Already paid",
    ClickError.ORDER_NOT_FOUND: "User does not exist",
    ClickError.PAYMENT_NOT_FOUND: "Transaction does not exist",
    ClickError.CANNOT_HOLD: "Failed to update user",
    ClickError.BAD_REQUEST: "Error in request from click",
    ClickError.CANCELLED: "Transaction cancelled",
}


class _Refused(Exception):
    def __init__(self, error: ClickError) -> None:
        super().__init__(error)
        self.error = error


def signature(form: Mapping[str, str], secret: str, *, complete: bool) -> str:
    parts = [
        form.get("click_trans_id", ""),
        form.get("service_id", ""),
        secret,
        form.get("merchant_trans_id", ""),
        *([form.get("merchant_prepare_id", "")] if complete else []),
        form.get("amount", ""),
        form.get("action", ""),
        form.get("sign_time", ""),
    ]
    return hashlib.md5("".join(parts).encode()).hexdigest()  # noqa: S324 (Click's protocol)


def _signed_by(
    settings: Settings, form: Mapping[str, str], *, complete: bool
) -> PaymentMerchant | None:
    for merchant in settings.payment_merchants:
        if merchant.provider == _CLICK and merchant.service_id == form.get("service_id"):
            expected = signature(form, merchant.secret_key.get_secret_value(), complete=complete)
            given = form.get("sign_string", "").lower().encode()
            return merchant if hmac.compare_digest(expected.encode(), given) else None
    return None


def _check_amount(form: Mapping[str, str], amount_minor: int) -> None:
    amount = form.get("amount", "")
    if _AMOUNT.fullmatch(amount) is None or Decimal(amount) != amount_minor:
        raise _Refused(ClickError.AMOUNT)


def _prepare(
    session: Session,
    settings: Settings,
    merchant: PaymentMerchant,
    form: Mapping[str, str],
    now: datetime,
) -> int:
    order = payments.merchant_order(session, merchant, form.get("merchant_trans_id"))
    if order is None:
        raise _Refused(ClickError.ORDER_NOT_FOUND)
    payments.release_expired_payment(session, order.id, now)
    payment = payments.find_payment(session, _CLICK, merchant, form["click_trans_id"])
    if payment is not None and payment.order_id != order.id:
        raise _Refused(ClickError.BAD_REQUEST)
    if payment is not None and payment.cancelled_at is not None:
        raise _Refused(ClickError.CANCELLED)
    _check_amount(form, order.total_minor)
    if payment is not None and payment.state == ProviderPaymentState.CREATED.value:
        return payment.id
    if order.payment_status == ConsumerOrderPaymentStatus.PAID.value:
        raise _Refused(ClickError.ALREADY_PAID)
    if payments.is_pending(order):
        raise _Refused(ClickError.CANNOT_HOLD)
    if not settings.online_payments_enabled or not payments.is_payable(order):
        raise _Refused(ClickError.CANCELLED)
    return payments.begin(
        session,
        order,
        merchant,
        external_id=form["click_trans_id"],
        provider_time_ms=int(now.timestamp() * 1000),
        now=now,
    ).id


def _complete(
    session: Session, merchant: PaymentMerchant, form: Mapping[str, str], now: datetime
) -> int:
    number = form.get("merchant_prepare_id", "")
    payment = None
    if _NUMBER.fullmatch(number) is not None:
        payment = payments.lock_payment(
            session,
            select(ProviderPayment).where(
                ProviderPayment.id == int(number),
                ProviderPayment.provider == _CLICK.value,
                ProviderPayment.merchant_ref == merchant.ref,
            ),
        )
    if payment is None or str(payment.order_id) != form.get("merchant_trans_id", "").lower():
        raise _Refused(ClickError.PAYMENT_NOT_FOUND)
    if payment.cancelled_at is not None:
        raise _Refused(ClickError.CANCELLED)
    if int(form["error"]) < 0:
        # Click took no money, or gave it back.
        payments.cancel(session, payment, int(form["error"]), now)
        raise _Refused(ClickError.CANCELLED)
    _check_amount(form, payment.amount_minor)
    if payment.state == ProviderPaymentState.PERFORMED.value:
        raise _Refused(ClickError.ALREADY_PAID)
    payments.perform(session, payment, now)
    return payment.id


def answer(
    session: Session,
    settings: Settings,
    form: Mapping[str, str],
    *,
    complete: bool,
    now: datetime,
) -> dict[str, Any]:
    number = form.get("click_trans_id", "")
    reply: dict[str, Any] = {
        "click_trans_id": int(number) if _NUMBER.fullmatch(number) else None,
        "merchant_trans_id": form.get("merchant_trans_id", "")[:64],
    }
    own_field = "merchant_confirm_id" if complete else "merchant_prepare_id"
    try:
        merchant = _signed_by(settings, form, complete=complete)
        if merchant is None:
            raise _Refused(ClickError.SIGN)
        if form.get("action") != (COMPLETE if complete else PREPARE):
            raise _Refused(ClickError.ACTION)
        if reply["click_trans_id"] is None or _CODE.fullmatch(form.get("error", "")) is None:
            raise _Refused(ClickError.BAD_REQUEST)
        if complete:
            own_id = _complete(session, merchant, form, now)
        else:
            own_id = _prepare(session, settings, merchant, form, now)
        return {**reply, own_field: own_id, "error": 0, "error_note": "Success"}
    except _Refused as refused:
        return {
            **reply,
            own_field: None,
            "error": int(refused.error),
            "error_note": _NOTES[refused.error],
        }
