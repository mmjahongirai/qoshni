"""Kinds of in-app notifications the server creates."""

from __future__ import annotations

from enum import StrEnum


class NotificationKind(StrEnum):
    # To the business owner.
    ORDER_PLACED = "order_placed"
    ORDER_CANCELLED = "order_cancelled"
    REVIEW_RECEIVED = "review_received"
    # To the buyer.
    ORDER_ACCEPTED = "order_accepted"
    ORDER_REJECTED = "order_rejected"
    ORDER_EXPIRED = "order_expired"
    ORDER_READY = "order_ready"
    ORDER_OUT_FOR_DELIVERY = "order_out_for_delivery"
    ORDER_FULFILLED = "order_fulfilled"
    REVIEW_REPLIED = "review_replied"
    SUPPORT_ANSWERED = "support_answered"


NOTIFICATION_KINDS: tuple[str, ...] = tuple(kind.value for kind in NotificationKind)

NOTIFICATION_LIST_DEFAULT = 50
NOTIFICATION_LIST_MAX = 100
