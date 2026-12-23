"""Discount arithmetic: whole so'm, no stacking, same input gives same result."""

import random

from app.domain.trade_rules import DiscountableLine, DiscountRule, order_discount

_BREAD = DiscountableLine("bread", 8_000, 2)
_MILK = DiscountableLine("milk", 12_345, 1)


def _all(**value) -> DiscountRule:
    return DiscountRule(None, **value)


def _item(item: str, **value) -> DiscountRule:
    return DiscountRule(item, **value)


def test_no_rules_no_discount() -> None:
    assert order_discount([_BREAD, _MILK], []) == 0
    assert order_discount([], [_all(amount_minor=5)]) == 0


def test_percent_is_rounded_down_per_line() -> None:
    assert order_discount([_MILK], [_all(percent_bp=1_000)]) == 1_234
    assert order_discount([_BREAD, _MILK], [_all(percent_bp=1_000)]) == 1_600 + 1_234


def test_item_discount_touches_only_that_item() -> None:
    assert order_discount([_BREAD, _MILK], [_item("bread", amount_minor=500)]) == 1_000
    assert order_discount([_MILK], [_item("bread", percent_bp=5_000)]) == 0


def test_each_line_takes_only_its_best_discount() -> None:
    rules = [_all(percent_bp=1_000), _item("bread", percent_bp=2_000), _item("bread", amount_minor=100)]
    assert order_discount([_BREAD, _MILK], rules) == 3_200 + 1_234


def test_whole_order_amount_replaces_smaller_line_discounts() -> None:
    rules = [_all(percent_bp=1_000), _all(amount_minor=5_000)]
    assert order_discount([_BREAD, _MILK], rules) == 5_000
    assert order_discount([_BREAD, _MILK], [_all(percent_bp=5_000), _all(amount_minor=5_000)]) > 5_000


def test_an_amount_never_makes_anything_free() -> None:
    assert order_discount([_BREAD], [_item("bread", amount_minor=8_000)]) == 0
    assert order_discount([_BREAD], [_all(amount_minor=16_000)]) == 0
    assert order_discount([_BREAD], [_all(amount_minor=15_999)]) == 15_999


def test_order_of_rules_and_lines_does_not_matter() -> None:
    rules = [
        _all(percent_bp=700),
        _all(amount_minor=2_000),
        _item("bread", percent_bp=2_500),
        _item("milk", amount_minor=999),
    ]
    lines = [_BREAD, _MILK]
    expected = order_discount(lines, rules)
    shuffler = random.Random(7)
    for _ in range(20):
        shuffler.shuffle(rules)
        shuffler.shuffle(lines)
        assert order_discount(lines, rules) == expected
