"""Where the buyer goes to pay. Building a link changes nothing."""

from __future__ import annotations

import base64
from urllib.parse import urlencode

from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.models.consumer_orders import ConsumerOrder
from app.domain.online_payment import OnlinePaymentProvider
from app.domain.payment_merchants import PaymentMerchant, merchant_for
from app.services.online_payments.payments import is_payable, order_business_id

PAYME_ACCOUNT_FIELD = "order_id"
TIYIN_PER_SOM = 100


def payment_options(
    session: Session, settings: Settings, order: ConsumerOrder
) -> dict[OnlinePaymentProvider, PaymentMerchant]:
    """How this order can be paid online now; empty while payments are off."""
    merchants = settings.payment_merchants
    if not settings.online_payments_enabled or not merchants or not is_payable(order):
        return {}
    business_id = order_business_id(session, order)
    if business_id is None:
        return {}
    found = {p: merchant_for(merchants, p, business_id) for p in OnlinePaymentProvider}
    return {provider: merchant for provider, merchant in found.items() if merchant is not None}


def checkout_url(settings: Settings, merchant: PaymentMerchant, order: ConsumerOrder) -> str:
    back = settings.online_payment_return_url
    if merchant.provider == OnlinePaymentProvider.PAYME:
        parts = [
            f"m={merchant.merchant_id}",
            f"ac.{PAYME_ACCOUNT_FIELD}={order.id}",
            f"a={order.total_minor * TIYIN_PER_SOM}",
            *([f"c={back}"] if back else []),
        ]
        packed = base64.b64encode(";".join(parts).encode()).decode()
        return f"{settings.payme_checkout_url}/{packed}"
    query = {
        "service_id": merchant.service_id,
        "merchant_id": merchant.merchant_id,
        "amount": f"{order.total_minor}.00",
        "transaction_param": str(order.id),
        **({"return_url": back} if back else {}),
    }
    return f"{settings.click_checkout_url}?{urlencode(query)}"
