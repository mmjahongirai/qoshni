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


class ConsumerOrderFulfillmentStatus(StrEnum):
    """Where an accepted order is on its way to the buyer.

    ``ready`` means the shop has the order waiting for pickup; ``fulfilled``
    means it was handed over. Only accepted orders move past ``not_started``.
    """

    NOT_STARTED = "not_started"
    IN_PROGRESS = "in_progress"
    READY = "ready"
    FULFILLED = "fulfilled"
