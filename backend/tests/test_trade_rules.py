"""Minimum order and discounts, from the owner's settings to the placed order."""

from __future__ import annotations

import uuid
from datetime import UTC, datetime, timedelta

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import func, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.consumer_orders import CheckoutQuote, ConsumerOrder, InventoryReservation
from app.db.models.trade_rules import Discount
from app.domain.trade_rules import BUSINESS_DISCOUNTS_MAX
from app.services.demo_catalog.seed import demo_business_stable_id
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BREAD,
    _BUYER,
    _OWNER,
    _business_id,
    _hire,
    _items_url,
    _orders_url,
    _place_bread_order,
    _sign_in,
    client,
    engine,
)


def _lines(quantity: int = 1) -> list[dict]:
    return [
        {
            "business_stable_id": demo_business_stable_id("baraka-market"),
            "catalog_item_stable_id": _BREAD,
            "quantity": quantity,
        }
    ]


def _checkout(client: TestClient, buyer: dict, path: str, quantity: int = 1):
    return client.post(
        f"/api/v1/checkout/{path}",
        headers=buyer,
        json={"fulfillment_type": "pickup", "lines": _lines(quantity)},
    )


def _order(client: TestClient, buyer: dict, quote: dict, quantity: int = 1):
    return client.post(
        "/api/v1/orders",
        headers={**buyer, "Idempotency-Key": str(uuid.uuid4())},
        json={
            "fulfillment_type": "pickup",
            "checkout_correlation_id": "trade",
            "server_quote_id": quote["quote_id"],
            "server_quote_revision": quote["pricing_revision"],
            "lines": _lines(quantity),
        },
    )


def _bread(client: TestClient, owner: dict) -> dict:
    items = client.get(_items_url(), headers=owner).json()["items"]
    return next(item for item in items if item["catalog_item_stable_id"] == _BREAD)


@pytest.fixture
def shop(client: TestClient):
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    base = f"/api/v1/business/{_business_id(client, owner)}"
    return owner, buyer, base, _bread(client, owner)["unit_price_minor"]


def _discount(client: TestClient, owner: dict, base: str, **body) -> dict:
    created = client.post(f"{base}/discounts", headers=owner, json=body)
    assert created.status_code == 201, created.text
    return created.json()


def _minimum(client: TestClient, owner: dict, base: str, value: int | None) -> None:
    saved = client.put(f"{base}/order-rules", headers=owner, json={"min_order_minor": value})
    assert saved.status_code == 200, saved.text
    assert client.get(f"{base}/order-rules", headers=owner).json() == {"min_order_minor": value}


def test_discount_reaches_the_quote_and_every_order_view(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    _discount(client, owner, base, percent=10)
    subtotal = price * 2
    expected = (subtotal, subtotal // 10, subtotal - subtotal // 10)

    def amounts(body: dict) -> tuple[int, int, int]:
        return body["subtotal_minor"], body["discount_minor"], body["total_minor"]

    prepared = _checkout(client, buyer, "prepare", 2).json()
    assert amounts(prepared) == expected
    quote = _checkout(client, buyer, "quotes", 2).json()
    assert amounts(quote) == expected
    order = _order(client, buyer, quote, 2)
    assert order.status_code == 200, order.text
    assert amounts(order.json()) == expected
    assert amounts(client.get("/api/v1/orders", headers=buyer).json()["orders"][0]) == expected
    assert amounts(client.get(_orders_url(), headers=owner).json()["orders"][0]) == expected


def test_a_discount_that_changed_needs_a_new_quote(client: TestClient, shop, engine: Engine) -> None:
    owner, buyer, base, price = shop
    quote = _checkout(client, buyer, "quotes").json()
    created = _discount(client, owner, base, percent=10)
    stale = _order(client, buyer, quote)
    assert (stale.status_code, stale.json()["code"]) == (400, "stale_quote")

    discounted = _checkout(client, buyer, "quotes").json()
    ended = client.post(f"{base}/discounts/{created['discount_id']}/end", headers=owner)
    assert (ended.status_code, ended.json()["state"]) == (200, "ended")
    stale = _order(client, buyer, discounted)
    assert (stale.status_code, stale.json()["code"]) == (400, "stale_quote")
    with Session(engine) as session:
        assert session.scalar(select(func.count()).select_from(ConsumerOrder)) == 0

    fresh = _checkout(client, buyer, "quotes").json()
    assert _order(client, buyer, fresh).json()["total_minor"] == price


def test_a_discount_expires_between_quote_and_order(client: TestClient, shop, engine: Engine) -> None:
    owner, buyer, base, _ = shop
    created = _discount(
        client, owner, base, percent=10, ends_at=(datetime.now(UTC) + timedelta(hours=1)).isoformat()
    )
    quote = _checkout(client, buyer, "quotes").json()
    with Session(engine) as session:
        row = session.get(Discount, uuid.UUID(created["discount_id"]))
        row.starts_at = datetime.now(UTC) - timedelta(hours=2)
        row.ends_at = datetime.now(UTC) - timedelta(seconds=1)
        session.commit()
    assert _order(client, buyer, quote).json()["code"] == "stale_quote"
    listed = client.get(f"{base}/discounts", headers=owner).json()["discounts"]
    assert [d["state"] for d in listed] == ["ended"]


def test_a_scheduled_discount_does_not_apply_yet(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    later = (datetime.now(UTC) + timedelta(days=1)).isoformat()
    assert _discount(client, owner, base, percent=50, starts_at=later)["state"] == "scheduled"
    assert _checkout(client, buyer, "prepare").json()["total_minor"] == price


def test_minimum_order(client: TestClient, shop, engine: Engine) -> None:
    owner, buyer, base, price = shop
    quote = _checkout(client, buyer, "quotes").json()
    _minimum(client, owner, base, price * 2)

    prepared = _checkout(client, buyer, "prepare").json()
    assert (prepared["minimum_order_minor"], prepared["meets_minimum"]) == (price * 2, False)
    refused = _checkout(client, buyer, "quotes")
    assert (refused.status_code, refused.json()["code"]) == (400, "below_minimum_order")
    # A quote from before the rule does not get around it.
    refused = _order(client, buyer, quote)
    assert (refused.status_code, refused.json()["code"]) == (400, "below_minimum_order")
    with Session(engine) as session:
        assert session.scalar(select(func.count()).select_from(InventoryReservation)) == 0
        assert session.scalar(select(func.count()).select_from(CheckoutQuote)) == 1

    # Counted before the discount, so a discount cannot push the order below it.
    _discount(client, owner, base, percent=50)
    assert _checkout(client, buyer, "prepare", 2).json()["meets_minimum"] is True
    _place_bread_order(client, buyer, 2)

    _minimum(client, owner, base, None)
    _place_bread_order(client, buyer)


def test_item_discount_uses_only_items_of_this_business(client: TestClient, shop) -> None:
    owner, buyer, base, price = shop
    bread = _bread(client, owner)
    created = _discount(
        client, owner, base, catalog_item_id=bread["catalog_item_id"], amount_minor=500
    )
    assert created["catalog_item_title"] == bread["title"]
    assert _checkout(client, buyer, "prepare", 3).json()["total_minor"] == (price - 500) * 3

    foreign = client.get(_items_url("samarkand-cafe"), headers=owner).json()["items"][0]
    refused = client.post(
        f"{base}/discounts",
        headers=owner,
        json={"catalog_item_id": foreign["catalog_item_id"], "percent": 5},
    )
    assert (refused.status_code, refused.json()["code"]) == (404, "catalog_item_not_found")


def test_a_discount_of_one_business_does_not_touch_another(client: TestClient, shop) -> None:
    owner, buyer, _, price = shop
    cafe = f"/api/v1/business/{_business_id(client, owner, 'samarkand-cafe')}"
    created = _discount(client, owner, cafe, percent=50)
    _minimum(client, owner, cafe, 900_000_000)
    assert _checkout(client, buyer, "prepare").json()["total_minor"] == price
    market = f"/api/v1/business/{_business_id(client, owner)}"
    missing = client.post(f"{market}/discounts/{created['discount_id']}/end", headers=owner)
    assert (missing.status_code, missing.json()["code"]) == (404, "discount_not_found")


@pytest.mark.parametrize(
    "body",
    [
        {},
        {"percent": 10, "amount_minor": 100},
        {"percent": 0},
        {"percent": 91},
        {"amount_minor": 0},
        {"percent": 10, "ends_at": "2020-01-01T00:00:00Z"},
        {"percent": 10, "starts_at": "2030-01-02T00:00:00Z", "ends_at": "2030-01-01T00:00:00Z"},
        {"percent": 10, "ends_at": "2030-01-01T00:00:00"},
    ],
)
def test_invalid_discounts(client: TestClient, shop, body: dict) -> None:
    owner, _, base, _ = shop
    assert client.post(f"{base}/discounts", headers=owner, json=body).status_code == 422


def test_invalid_minimum(client: TestClient, shop) -> None:
    owner, _, base, _ = shop
    for body in ({}, {"min_order_minor": 0}, {"min_order_minor": 1_000_000_001}):
        assert client.put(f"{base}/order-rules", headers=owner, json=body).status_code == 422


def test_who_may_change_the_rules(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    paths = [("GET", "order-rules", None), ("GET", "discounts", None)]
    writes = [
        ("PUT", "order-rules", {"min_order_minor": 1000}),
        ("POST", "discounts", {"percent": 5}),
        ("POST", f"discounts/{uuid.uuid4()}/end", None),
    ]
    for method, path, body in paths + writes:
        assert client.request(method, f"{base}/{path}", json=body).status_code == 401
        assert client.request(method, f"{base}/{path}", headers=buyer, json=body).status_code == 404

    business_id = base.rsplit("/", 1)[1]
    worker, staff_id = _hire(client, owner, business_id, "operator")
    for method, path, body in paths + writes:
        assert client.request(method, f"{base}/{path}", headers=worker, json=body).status_code == 403
    client.patch(f"{base}/staff/{staff_id}", headers=owner, json={"role": "manager"})
    assert client.get(f"{base}/discounts", headers=worker).status_code == 200
    _discount(client, worker, base, percent=5)


def test_discount_limit(client: TestClient, shop, engine: Engine) -> None:
    owner, _, base, _ = shop
    first = _discount(client, owner, base, percent=1)
    with Session(engine) as session:
        for _ in range(BUSINESS_DISCOUNTS_MAX - 1):
            session.add(
                Discount(
                    business_id=uuid.UUID(base.rsplit("/", 1)[1]),
                    scope="all",
                    percent_bp=100,
                    starts_at=datetime.now(UTC),
                    status="active",
                )
            )
        session.commit()
    full = client.post(f"{base}/discounts", headers=owner, json={"percent": 2})
    assert (full.status_code, full.json()["code"]) == (409, "discount_limit_reached")
    client.post(f"{base}/discounts/{first['discount_id']}/end", headers=owner)
    _discount(client, owner, base, percent=2)
