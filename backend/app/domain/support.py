"""Questions people send to support."""

from __future__ import annotations

from enum import StrEnum

SUPPORT_TEXT_MAX_LENGTH = 2000
TICKETS_PER_DAY_MAX = 10


class SupportCategory(StrEnum):
    ORDER = "order"
    PAYMENT = "payment"
    DELIVERY = "delivery"
    BUSINESS = "business"
    ACCOUNT = "account"
    OTHER = "other"


class SupportTicketStatus(StrEnum):
    OPEN = "open"
    ANSWERED = "answered"
