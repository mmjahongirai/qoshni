"""Payme Merchant API: the JSON-RPC calls Payme makes to us.

https://developer.help.paycom.uz/protokol-merchant-api/ . Amounts are in tiyin
and times in milliseconds. Every answer is HTTP 200; problems are in ``error``.
"""

from __future__ import annotations

import base64
import binascii
import hmac
import json
from datetime import datetime
from typing import Any

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.provider_payment import ProviderPayment
from app.domain.online_payment import (
    PENDING_PAYMENT_TTL,
    OnlinePaymentProvider,
    ProviderPaymentState,
)
from app.services.auth.time_utils import as_utc
from app.services.online_payments import payments
from app.services.online_payments.checkout import PAYME_ACCOUNT_FIELD, TIYIN_PER_SOM
from app.domain.payment_merchants import PaymentMerchant

_PAYME = OnlinePaymentProvider.PAYME
_TTL_MS = int(PENDING_PAYMENT_TTL.total_seconds() * 1000)
_STATES = {
    ProviderPaymentState.CREATED.value: 1,
    ProviderPaymentState.PERFORMED.value: 2,
    ProviderPaymentState.CANCELLED.value: -1,
    ProviderPaymentState.REFUNDED.value: -2,
}
_BIGINT_MAX = 2**63 - 1

PARSE_ERROR = -32700
INVALID_REQUEST = -32600
METHOD_NOT_FOUND = -32601
NO_PRIVILEGE = -32504
WRONG_AMOUNT = -31001
NOT_FOUND = -31003
CANNOT_PERFORM = -31008
ORDER_NOT_FOUND = -31050
ORDER_NOT_PAYABLE = -31051
ORDER_BEING_PAID = -31052

_MESSAGES = {
    PARSE_ERROR: ("Ошибка разбора JSON", "JSON o'qilmadi", "Invalid JSON"),
    INVALID_REQUEST: ("Неверный запрос", "So'rov noto'g'ri", "Invalid request"),
    METHOD_NOT_FOUND: ("Метод не найден", "Metod topilmadi", "Method not found"),
    NO_PRIVILEGE: ("Недостаточно привилегий", "Ruxsat yetarli emas", "Insufficient privileges"),
    WRONG_AMOUNT: ("Неверная сумма", "Summa noto'g'ri", "Wrong amount"),
    NOT_FOUND: ("Транзакция не найдена", "Tranzaksiya topilmadi", "Transaction not found"),
    CANNOT_PERFORM: (
        "Невозможно выполнить операцию",
        "Amalni bajarib bo'lmaydi",
        "The operation is not possible",
    ),
    ORDER_NOT_FOUND: ("Заказ не найден", "Buyurtma topilmadi", "Order not found"),
    ORDER_NOT_PAYABLE: (
        "Этот заказ нельзя оплатить",
        "Bu buyurtmani to'lab bo'lmaydi",
        "This order cannot be paid",
    ),
    ORDER_BEING_PAID: (
        "Заказ уже оплачивается",
        "Buyurtma uchun to'lov ketmoqda",
        "The order is already being paid",
    ),
}


class PaymeError(Exception):
    def __init__(self, code: int, data: str | None = None) -> None:
        super().__init__(code)
        self.code = code
        self.data = data


def merchant_from_header(settings: Settings, header: str | None) -> PaymentMerchant | None:
    """The account whose key came as the Basic password."""
    scheme, _, encoded = (header or "").partition(" ")
    if scheme.lower() != "basic":
        return None
    try:
        login, separator, key = base64.b64decode(encoded, validate=True).partition(b":")
    except (binascii.Error, ValueError):
        return None
    if not login or not separator:
        return None
    found = None
    for merchant in settings.payment_merchants:
        expected = merchant.secret_key.get_secret_value().encode()
        if merchant.provider == _PAYME and hmac.compare_digest(expected, key):
            found = merchant
    return found


def _ms(moment: datetime | None) -> int:
    return 0 if moment is None else int(as_utc(moment).timestamp() * 1000)


def _integer(params: dict[str, Any], name: str) -> int:
    value = params.get(name)
    if type(value) is not int or not 0 <= value <= _BIGINT_MAX:
        raise PaymeError(INVALID_REQUEST, name)
    return value


def _external_id(params: dict[str, Any]) -> str:
    value = params.get("id")
    if not isinstance(value, str) or not 0 < len(value) <= 64:
        raise PaymeError(INVALID_REQUEST, "id")
    return value


class PaymeMerchantApi:
    def __init__(
        self, session: Session, settings: Settings, merchant: PaymentMerchant, now: datetime
    ) -> None:
        self._session = session
        self._enabled = settings.online_payments_enabled
        self._merchant = merchant
        self._now = now
        self._methods = {
            "CheckPerformTransaction": self._check_perform,
            "CreateTransaction": self._create,
            "PerformTransaction": self._perform,
            "CancelTransaction": self._cancel,
            "CheckTransaction": self._check,
            "GetStatement": self._statement,
        }

    def call(self, method: str, params: dict[str, Any]) -> dict[str, Any]:
        handler = self._methods.get(method)
        if handler is None:
            raise PaymeError(METHOD_NOT_FOUND, method[:64])
        return handler(params)

    def _order(self, params: dict[str, Any], being_paid: PaymeError) -> ConsumerOrder:
        """The order this payment is for, if it can be paid with this amount."""
        amount = _integer(params, "amount")
        account = params.get("account")
        if not isinstance(account, dict):
            raise PaymeError(INVALID_REQUEST, "account")
        order = payments.merchant_order(
            self._session, self._merchant, account.get(PAYME_ACCOUNT_FIELD)
        )
        if order is None:
            raise PaymeError(ORDER_NOT_FOUND, PAYME_ACCOUNT_FIELD)
        payments.release_expired_payment(self._session, order.id, self._now)
        if payments.is_pending(order):
            raise being_paid
        if not self._enabled or not payments.is_payable(order):
            raise PaymeError(ORDER_NOT_PAYABLE, PAYME_ACCOUNT_FIELD)
        if amount != order.total_minor * TIYIN_PER_SOM:
            raise PaymeError(WRONG_AMOUNT)
        return order

    def _payment(self, params: dict[str, Any]) -> ProviderPayment:
        payment = payments.find_payment(
            self._session, _PAYME, self._merchant, _external_id(params)
        )
        if payment is None:
            raise PaymeError(NOT_FOUND)
        return payment

    def _check_perform(self, params: dict[str, Any]) -> dict[str, Any]:
        self._order(params, PaymeError(ORDER_BEING_PAID, PAYME_ACCOUNT_FIELD))
        return {"allow": True}

    def _create(self, params: dict[str, Any]) -> dict[str, Any]:
        external_id = _external_id(params)
        started = _integer(params, "time")
        payment = payments.find_payment(self._session, _PAYME, self._merchant, external_id)
        if payment is None:
            try:
                order = self._order(params, PaymeError(CANNOT_PERFORM))
            except PaymeError:
                # A repeat may have been waiting for the first call to finish.
                payment = payments.find_payment(
                    self._session, _PAYME, self._merchant, external_id
                )
                if payment is None:
                    raise
            else:
                if _ms(self._now) - started > _TTL_MS:
                    raise PaymeError(CANNOT_PERFORM)
                payment = payments.begin(
                    self._session,
                    order,
                    self._merchant,
                    external_id=external_id,
                    provider_time_ms=started,
                    now=self._now,
                )
        if (
            payments.cancel_if_expired(self._session, payment, self._now)
            or payment.state != ProviderPaymentState.CREATED.value
        ):
            raise PaymeError(CANNOT_PERFORM)
        return {
            "create_time": _ms(payment.created_at),
            "transaction": str(payment.id),
            "state": _STATES[payment.state],
        }

    def _perform(self, params: dict[str, Any]) -> dict[str, Any]:
        payment = self._payment(params)
        if payments.cancel_if_expired(self._session, payment, self._now):
            raise PaymeError(CANNOT_PERFORM)
        if payment.state == ProviderPaymentState.CREATED.value:
            payments.perform(self._session, payment, self._now)
        if payment.state != ProviderPaymentState.PERFORMED.value:
            raise PaymeError(CANNOT_PERFORM)
        return {
            "transaction": str(payment.id),
            "perform_time": _ms(payment.performed_at),
            "state": _STATES[payment.state],
        }

    def _cancel(self, params: dict[str, Any]) -> dict[str, Any]:
        payment = self._payment(params)
        reason = _integer(params, "reason")
        if payment.cancelled_at is None:
            payments.cancel(self._session, payment, min(reason, 2**31 - 1), self._now)
        return {
            "transaction": str(payment.id),
            "cancel_time": _ms(payment.cancelled_at),
            "state": _STATES[payment.state],
        }

    def _check(self, params: dict[str, Any]) -> dict[str, Any]:
        return self._times(self._payment(params))

    def _times(self, payment: ProviderPayment) -> dict[str, Any]:
        return {
            "create_time": _ms(payment.created_at),
            "perform_time": _ms(payment.performed_at),
            "cancel_time": _ms(payment.cancelled_at),
            "transaction": str(payment.id),
            "state": _STATES[payment.state],
            "reason": payment.cancel_reason,
        }

    def _statement(self, params: dict[str, Any]) -> dict[str, Any]:
        """What Payme compares with its own list of payments."""
        rows = self._session.scalars(
            select(ProviderPayment)
            .where(
                ProviderPayment.provider == _PAYME.value,
                ProviderPayment.merchant_ref == self._merchant.ref,
                ProviderPayment.provider_time_ms >= _integer(params, "from"),
                ProviderPayment.provider_time_ms <= _integer(params, "to"),
            )
            .order_by(ProviderPayment.provider_time_ms, ProviderPayment.id)
        )
        return {
            "transactions": [
                {
                    "id": row.external_id,
                    "time": row.provider_time_ms,
                    "amount": row.amount_minor * TIYIN_PER_SOM,
                    "account": {PAYME_ACCOUNT_FIELD: str(row.order_id)},
                    **self._times(row),
                }
                for row in rows
            ]
        }


def answer(
    session: Session, settings: Settings, *, authorization: str | None, body: bytes, now: datetime
) -> dict[str, Any]:
    request_id = None
    try:
        merchant = merchant_from_header(settings, authorization)
        try:
            request = json.loads(body)
        except (ValueError, RecursionError):
            request = None
        if isinstance(request, dict) and type(request.get("id")) in (int, str):
            request_id = request["id"]
        if merchant is None:
            raise PaymeError(NO_PRIVILEGE)
        if request is None:
            raise PaymeError(PARSE_ERROR)
        if not isinstance(request, dict):
            raise PaymeError(INVALID_REQUEST)
        method, params = request.get("method"), request.get("params")
        if not isinstance(method, str) or not isinstance(params, dict):
            raise PaymeError(INVALID_REQUEST)
        result = PaymeMerchantApi(session, settings, merchant, now).call(method, params)
        return {"result": result, "id": request_id}
    except PaymeError as error:
        ru, uz, en = _MESSAGES[error.code]
        return {
            "error": {
                "code": error.code,
                "message": {"ru": ru, "uz": uz, "en": en},
                "data": error.data,
            },
            "id": request_id,
        }
