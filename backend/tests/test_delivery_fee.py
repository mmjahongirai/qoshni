"""Delivery settings, from the owner's choice to the placed order."""

from __future__ import annotations

import pytest
from fastapi.testclient import TestClient

from app.domain.trade_rules import delivery_fee
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _hire,
    _orders_url,
    _sign_in,
    client,
    engine,
)
from tests.test_trade_rules import _discount, _lines, _minimum, _order, shop  # noqa: F401


def _home(client: TestClient, buyer: dict) -> str:
    """The buyer's saved address, about 2.2 km north of the test branch."""
    places = client.get("/api/v1/saved-places", headers=buyer).json()
    if places:
        return places[0]["id"]
    created = client.post(
        "/api/v1/saved-places",
        headers=buyer,
        json={"label": "Uy", "latitude": 41.32, "longitude": 69.24, "street": "Navoiy"},
    )
    assert created.status_code == 201, created.text
    return created.json()["id"]


def _checkout(client: TestClient, buyer: dict, path: str, kind: str = "delivery", quantity: int = 1):
    return client.post(
        f"/api/v1/checkout/{path}",
        headers=buyer,
        json={
            "fulfillment_type": kind,
            "saved_place_id": _home(client, buyer),
            "lines": _lines(quantity),
        },
    )


def _place(client: TestClient, buyer: dict, quote: dict, quantity: int = 1):
    return client.post(
        "/api/v1/orders",
        headers={**buyer, "Idempotency-Key": quote["quote_id"]},
        json={
            "fulfillment_type": "delivery",
            "saved_place_id": _home(client, buyer),
            "checkout_correlation_id": "delivery",
            "server_quote_id": quote["quote_id"],
            "server_quote_revision": quote["pricing_revision"],
            "lines": _lines(quantity),
        },
    )


def _save(client: TestClient, owner: dict, base: str, **body) -> dict:
    saved = client.put(f"{base}/delivery-settings", headers=owner, json=body)
    assert saved.status_code == 200, saved.text
    assert client.get(f"{base}/delivery-settings", headers=owner).json() == saved.json()
    return saved.json()


def _amounts(body: dict) -> tuple[int, int, int, int]:
    return tuple(
        body[key] for key in ("subtotal_minor", "discount_minor", "delivery_fee_minor", "total_minor")
    )


@pytest.mark.parametrize(
    ("subtotal", "free_over", "expected"),
    [(9_999, 10_000, 500), (10_000, 10_000, 0), (10**9, None, 500)],
)
def test_fee(subtotal: int, free_over: int | None, expected: int) -> None:
    assert delivery_fee(subtotal, flat_fee_minor=500, free_over_minor=free_over) == expected


def test_a_shop_that_set_nothing_does_not_deliver(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    off = {
        "mode": "off",
        "flat_fee_minor": None,
        "free_over_minor": None,
        "per_km_minor": None,
        "radius_m": None,
    }
    assert client.get(f"{base}/delivery-settings", headers=owner).json() == off
    prepared = _checkout(client, buyer, "prepare").json()
    assert prepared["delivery_available"] is False
    assert _amounts(prepared) == (price, 0, 0, price)
    refused = _checkout(client, buyer, "quotes")
    assert (refused.status_code, refused.json()["code"]) == (400, "delivery_unavailable")
    # Pickup is not affected.
    assert _checkout(client, buyer, "prepare", "pickup").json()["delivery_available"] is True
    assert _checkout(client, buyer, "quotes", "pickup").status_code == 200


def test_the_fee_reaches_the_quote_and_every_order_view(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    _save(client, owner, base, mode="flat", flat_fee_minor=7_000)
    _discount(client, owner, base, percent=10)
    subtotal = price * 2
    expected = (subtotal, subtotal // 10, 7_000, subtotal - subtotal // 10 + 7_000)
    assert _amounts(_checkout(client, buyer, "prepare", quantity=2).json()) == expected
    quote = _checkout(client, buyer, "quotes", quantity=2).json()
    assert _amounts(quote) == expected
    order = _place(client, buyer, quote, 2)
    assert order.status_code == 200, order.text
    assert _amounts(order.json()) == expected
    assert _amounts(client.get("/api/v1/orders", headers=buyer).json()["orders"][0]) == expected
    assert _amounts(client.get(_orders_url(), headers=owner).json()["orders"][0]) == expected
    accepted = client.post(
        f"{_orders_url()}/{order.json()['order_id']}/acceptance", headers=owner
    )
    assert _amounts(accepted.json()) == expected
    # Picking the order up costs nothing extra.
    assert _checkout(client, buyer, "quotes", "pickup").json()["delivery_fee_minor"] == 0


def test_free_delivery_counts_the_price_before_the_discount(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    _save(client, owner, base, mode="flat", flat_fee_minor=7_000, free_over_minor=price * 2)
    _discount(client, owner, base, percent=50)
    assert _checkout(client, buyer, "prepare").json()["delivery_fee_minor"] == 7_000
    assert _checkout(client, buyer, "prepare", quantity=2).json()["delivery_fee_minor"] == 0


def test_the_fee_does_not_help_to_reach_the_minimum(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    _save(client, owner, base, mode="flat", flat_fee_minor=7_000)
    _minimum(client, owner, base, price + 1)
    assert _checkout(client, buyer, "prepare").json()["meets_minimum"] is False
    assert _checkout(client, buyer, "quotes").json()["code"] == "below_minimum_order"


@pytest.mark.parametrize("change", [{"mode": "flat", "flat_fee_minor": 8_000}, {"mode": "off"}])
def test_a_changed_fee_needs_a_new_quote(client: TestClient, shop, change: dict) -> None:
    owner, buyer, base, _ = shop
    _save(client, owner, base, mode="flat", flat_fee_minor=7_000)
    quote = _checkout(client, buyer, "quotes").json()
    _save(client, owner, base, **change)
    stale = _place(client, buyer, quote)
    assert (stale.status_code, stale.json()["code"]) == (400, "stale_quote")


def test_a_delivery_quote_cannot_be_used_for_pickup(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    _save(client, owner, base, mode="flat", flat_fee_minor=7_000)
    quote = _checkout(client, buyer, "quotes").json()
    assert _order(client, buyer, quote).json()["code"] == "stale_quote"


@pytest.mark.parametrize(
    "body",
    [
        {"mode": "flat"},
        {"mode": "flat", "flat_fee_minor": -1},
        {"mode": "flat", "flat_fee_minor": 1_000_000_001},
        {"mode": "flat", "flat_fee_minor": 1, "free_over_minor": 0},
        {"mode": "off", "flat_fee_minor": 1},
        {"mode": "off", "free_over_minor": 1},
        {"mode": "distance"},
        {"mode": "distance", "flat_fee_minor": 0, "per_km_minor": 1_000},
        {"mode": "distance", "flat_fee_minor": 0, "radius_m": 5_000},
        {"mode": "distance", "per_km_minor": 1_000, "radius_m": 5_000},
        {"mode": "distance", "flat_fee_minor": 0, "per_km_minor": 0, "radius_m": 5_000},
        {"mode": "flat", "flat_fee_minor": 0, "per_km_minor": 1_000},
        {"mode": "flat", "flat_fee_minor": 0, "radius_m": 99},
        {"mode": "off", "radius_m": 5_000},
    ],
)
def test_wrong_settings_are_refused(client: TestClient, shop, body: dict) -> None:
    owner, _, base, _ = shop
    assert client.put(f"{base}/delivery-settings", headers=owner, json=body).status_code == 422


def test_who_may_change_the_settings(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    url = f"{base}/delivery-settings"
    body = {"mode": "flat", "flat_fee_minor": 0}
    assert client.get(url).status_code == 401
    assert client.put(url, headers=buyer, json=body).status_code == 404
    worker, staff_id = _hire(client, owner, base.rsplit("/", 1)[1], "operator")
    assert client.get(url, headers=worker).status_code == 403
    assert client.put(url, headers=worker, json=body).status_code == 403
    client.patch(f"{base}/staff/{staff_id}", headers=owner, json={"role": "manager"})
    _save(client, worker, base, **body)
