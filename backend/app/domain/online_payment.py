"""Card payments that Payme or Click take straight into the shop's own account."""

from __future__ import annotations

from datetime import timedelta
from enum import StrEnum

# Both providers drop a payment the buyer did not finish; Payme's rule is 12 hours.
PENDING_PAYMENT_TTL = timedelta(hours=12)


class OnlinePaymentProvider(StrEnum):
    PAYME = "payme"
    CLICK = "click"


class ProviderPaymentState(StrEnum):
    CREATED = "created"
    PERFORMED = "performed"
    CANCELLED = "cancelled"
    REFUNDED = "refunded"
