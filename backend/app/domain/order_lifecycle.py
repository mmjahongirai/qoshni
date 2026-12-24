"""Consumer order lifecycle (payment and fulfilment are separate concerns)."""

from enum import StrEnum


class ConsumerOrderStatus(StrEnum):
    """Authoritative purchase record status — not payment capture."""

    PENDING_ACCEPTANCE = "pending_acceptance"
    ACCEPTED = "accepted"
    REJECTED = "rejected"
    CANCELLED = "cancelled"
    EXPIRED = "expired"


class ConsumerOrderPaymentStatus(StrEnum):
    UNPAID = "unpaid"
    PAYMENT_PENDING = "payment_pending"
    PAID = "paid"
    REFUNDED = "refunded"


class ConsumerOrderPaymentMethod(StrEnum):
    """The money goes from the buyer to the shop; the platform never holds it.

    Every order starts as cash. Payme or Click replaces it once the buyer pays there.
    """

    CASH = "cash"
    PAYME = "payme"
    CLICK = "click"


# Open orders a buyer may have before the first one was handed over.
NEW_BUYER_OPEN_ORDERS_MAX = 2


class ConsumerOrderFulfillmentStatus(StrEnum):
    """Where an accepted order is on its way to the buyer.

    ``ready`` means the shop has packed the order; ``out_for_delivery`` is only
    for orders the shop brings; ``fulfilled`` means it was handed over. Only
    accepted orders move past ``not_started``.
    """

    NOT_STARTED = "not_started"
    IN_PROGRESS = "in_progress"
    READY = "ready"
    OUT_FOR_DELIVERY = "out_for_delivery"
    FULFILLED = "fulfilled"
