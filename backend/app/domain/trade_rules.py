"""Minimum order, delivery fee and business discounts (architecture section 11).

Amounts are whole so'm: ``minor`` means so'm, tiyin is not used.
"""

from __future__ import annotations

from collections.abc import Iterable
from dataclasses import dataclass
from enum import StrEnum


class DiscountScope(StrEnum):
    ALL = "all"
    ITEM = "item"


class DiscountStatus(StrEnum):
    """``ended`` means stopped by hand; dates are checked separately."""

    ACTIVE = "active"
    ENDED = "ended"


class DeliveryMode(StrEnum):
    """A fee by distance needs the buyer's address, which orders do not keep yet."""

    OFF = "off"
    FLAT = "flat"


TRADE_AMOUNT_MAX_MINOR = 1_000_000_000
DISCOUNT_PERCENT_MAX = 90
BASIS_POINTS_PER_PERCENT = 100
_BASIS_POINTS = 10_000
# Discounts that are running or still to come, per business.
BUSINESS_DISCOUNTS_MAX = 50


def delivery_fee(subtotal_minor: int, *, flat_fee_minor: int, free_over_minor: int | None) -> int:
    """``subtotal_minor`` is the price of the goods before discounts."""
    if free_over_minor is not None and subtotal_minor >= free_over_minor:
        return 0
    return flat_fee_minor


@dataclass(frozen=True, slots=True)
class DiscountRule:
    """``percent_bp`` or ``amount_minor`` is set, never both.

    An amount is taken off each unit of one item, or once off the whole order.
    """

    catalog_item_stable_id: str | None
    percent_bp: int | None = None
    amount_minor: int | None = None


@dataclass(frozen=True, slots=True)
class DiscountableLine:
    catalog_item_stable_id: str
    unit_price_minor: int
    quantity: int


def _line_discount(line: DiscountableLine, rule: DiscountRule) -> int:
    if rule.catalog_item_stable_id not in (None, line.catalog_item_stable_id):
        return 0
    if rule.percent_bp is not None:
        return line.unit_price_minor * line.quantity * rule.percent_bp // _BASIS_POINTS
    if rule.catalog_item_stable_id is None or rule.amount_minor is None:
        return 0
    # Never makes an item free: skipped once the price drops to the amount.
    if rule.amount_minor >= line.unit_price_minor:
        return 0
    return rule.amount_minor * line.quantity


def order_discount(lines: Iterable[DiscountableLine], rules: Iterable[DiscountRule]) -> int:
    """The discount on one business's lines. Discounts never add up.

    Each line takes its single best discount. An amount off the whole order is
    used instead when it is larger than all line discounts together.
    """
    lines = list(lines)
    rules = list(rules)
    subtotal = sum(line.unit_price_minor * line.quantity for line in lines)
    by_line = sum(max((_line_discount(line, rule) for rule in rules), default=0) for line in lines)
    whole_order = max(
        (
            rule.amount_minor
            for rule in rules
            if rule.catalog_item_stable_id is None
            and rule.amount_minor is not None
            and rule.amount_minor < subtotal
        ),
        default=0,
    )
    return max(by_line, whole_order)
