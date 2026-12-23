"""An address on the order, a fee by distance, the way to the buyer, and cash."""

from __future__ import annotations

import uuid

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.consumer_orders import ConsumerOrder
from app.domain.trade_rules import delivery_fee
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _WORKER,
    _decision_url,
    _orders_url,
    _place_bread_order,
    _sign_in,
    _try_bread_order,
    client,
    engine,
)
from tests.test_trade_rules import _lines, shop  # noqa: F401

_PLACE = {
    "label": "Uy",
    "latitude": 41.32,
    "longitude": 69.24,
    "street": "Navoiy",
    "house": "12",
    "landmark": "Dorixona yonida",
    "contact_phone": "+998 90 123 45 67",
}
_BY_DISTANCE = {
    "mode": "distance",
    "flat_fee_minor": 5_000,
    "per_km_minor": 1_000,
    "radius_m": 5_000,
}


def _place(client: TestClient, who: dict, **changes) -> str:
    created = client.post("/api/v1/saved-places", headers=who, json={**_PLACE, **changes})
    assert created.status_code == 201, created.text
    return created.json()["id"]


def _branch(client: TestClient, owner: dict, base: str, name: str, latitude: float | None) -> str:
    point = {} if latitude is None else {"latitude": latitude, "longitude": 69.24}
    created = client.post(
        f"{base}/branches",
        headers=owner,
        json={"name": name, "city": "Toshkent", "address_text": "Chilonzor 9", **point},
    )
    assert created.status_code == 201, created.text
    return created.json()["branch_id"]


def _settings(client: TestClient, owner: dict, base: str, **body):
    return client.put(f"{base}/delivery-settings", headers=owner, json=body)


def _price(client: TestClient, buyer: dict, path: str = "prepare", **body):
    return client.post(
        f"/api/v1/checkout/{path}",
        headers=buyer,
        json={"fulfillment_type": "delivery", "lines": _lines(), **body},
    )


def _order(client: TestClient, buyer: dict, quote: dict, **body):
    return client.post(
        "/api/v1/orders",
        headers={**buyer, "Idempotency-Key": str(uuid.uuid4())},
        json={
            "fulfillment_type": "delivery",
            "checkout_correlation_id": "address",
            "server_quote_id": quote["quote_id"],
            "server_quote_revision": quote["pricing_revision"],
            "lines": _lines(),
            **body,
        },
    )


def _delivered_order(client: TestClient, shop, **place) -> tuple[dict, dict, str]:
    """A delivery order the shop has accepted."""
    owner, buyer, base, _ = shop
    assert _settings(client, owner, base, mode="flat", flat_fee_minor=7_000).status_code == 200
    home = _place(client, buyer, **place)
    quote = _price(client, buyer, "quotes", saved_place_id=home).json()
    placed = _order(client, buyer, quote, saved_place_id=home)
    assert placed.status_code == 200, placed.text
    order_id = placed.json()["order_id"]
    assert client.post(_decision_url(order_id, "acceptance"), headers=owner).status_code == 200
    return owner, buyer, order_id


def _step(client: TestClient, owner: dict, order_id: str, step: str) -> int:
    return client.post(
        _decision_url(order_id, "fulfillment"), headers=owner, json={"fulfillment_status": step}
    ).status_code


def _kinds(client: TestClient, who: dict) -> list[str]:
    found = client.get("/api/v1/notifications", headers=who).json()["notifications"]
    return [notice["kind"] for notice in found]


@pytest.mark.parametrize(("metres", "expected"), [(0, 500), (1, 600), (1_000, 600), (1_001, 700)])
def test_each_started_kilometre_is_charged(metres: int, expected: int) -> None:
    fee = delivery_fee(
        1, flat_fee_minor=500, free_over_minor=None, per_km_minor=100, distance_m=metres
    )
    assert fee == expected


def test_address_parts_are_kept_changed_and_removed(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    place_id = _place(client, buyer, floor="  ")
    url = f"/api/v1/saved-places/{place_id}"
    [saved] = client.get("/api/v1/saved-places", headers=buyer).json()
    assert {key: saved[key] for key in _PLACE} == _PLACE
    assert saved["floor"] is None
    changed = client.patch(url, headers=buyer, json={"house": "14", "landmark": ""}).json()
    assert (changed["house"], changed["landmark"], changed["street"]) == ("14", None, "Navoiy")
    for wrong in ({"house": "1" * 25}, {"contact_phone": "call me"}, {"contact_phone": "+99890"}):
        assert client.patch(url, headers=buyer, json=wrong).status_code == 422


def test_delivery_needs_an_address_of_ones_own(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    _settings(client, owner, base, mode="flat", flat_fee_minor=7_000)
    foreign = _place(client, owner)
    for body in ({}, {"saved_place_id": foreign}):
        prepared = _price(client, buyer, **body).json()
        assert (prepared["delivery_available"], prepared["delivery_problem"]) == (
            False,
            "address_required",
        )
        assert prepared["delivery_fee_minor"] == 0
        refused = _price(client, buyer, "quotes", **body)
        assert (refused.status_code, refused.json()["code"]) == (400, "address_required")
    visit = {"fulfillment_type": "service_at_location"}
    assert _price(client, buyer, "quotes", **visit).json()["code"] == "address_required"
    home = _place(client, buyer)
    assert _price(client, buyer, "quotes", saved_place_id=home, **visit).status_code == 200


def test_fee_by_distance_from_the_chosen_branch(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    # A point on the map is needed first.
    refused = _settings(client, owner, base, **_BY_DISTANCE)
    assert (refused.status_code, refused.json()["code"]) == (409, "branch_location_required")
    near = _branch(client, owner, base, "Yaqin", 41.30)
    assert _settings(client, owner, base, **_BY_DISTANCE).status_code == 200
    home = _place(client, buyer)

    prepared = _price(client, buyer, saved_place_id=home).json()
    assert 2_200 < prepared["delivery_distance_m"] < 2_250
    assert prepared["delivery_fee_minor"] == 5_000 + 3 * 1_000

    far = _branch(client, owner, base, "Uzoq", 41.20)
    asked = _price(client, buyer, "quotes", saved_place_id=home)
    assert asked.json()["code"] == "branch_required"
    outside = _price(client, buyer, "quotes", saved_place_id=home, branch_id=far)
    assert outside.json()["code"] == "out_of_delivery_area"
    quote = _price(client, buyer, "quotes", saved_place_id=home, branch_id=near).json()
    assert quote["delivery_fee_minor"] == 8_000
    # The quoted fee does not hold for another branch or a moved address.
    assert (
        _order(client, buyer, quote, saved_place_id=home, branch_id=far).json()["code"]
        == "stale_quote"
    )
    url = f"/api/v1/saved-places/{home}"
    client.patch(url, headers=buyer, json={"latitude": 41.33})
    moved = _order(client, buyer, quote, saved_place_id=home, branch_id=near)
    assert moved.json()["code"] == "stale_quote"
    client.patch(url, headers=buyer, json={"latitude": 41.32})
    placed = _order(client, buyer, quote, saved_place_id=home, branch_id=near)
    assert placed.status_code == 200, placed.text
    assert placed.json()["delivery_fee_minor"] == 8_000


def test_a_branch_without_a_point_cannot_deliver_by_distance(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    _branch(client, owner, base, "Xaritada", 41.30)
    _settings(client, owner, base, **_BY_DISTANCE)
    hidden = _branch(client, owner, base, "Nuqtasiz", None)
    home = _place(client, buyer)
    prepared = _price(client, buyer, saved_place_id=home, branch_id=hidden).json()
    assert prepared["delivery_problem"] == "delivery_unavailable"


def test_radius_also_limits_a_flat_fee(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    _branch(client, owner, base, "Yaqin", 41.30)
    _settings(client, owner, base, mode="flat", flat_fee_minor=7_000, radius_m=2_000)
    home = _place(client, buyer)
    assert _price(client, buyer, saved_place_id=home).json()["delivery_problem"] == (
        "out_of_delivery_area"
    )
    _settings(client, owner, base, mode="flat", flat_fee_minor=7_000, radius_m=3_000)
    assert _price(client, buyer, saved_place_id=home).json()["delivery_fee_minor"] == 7_000


def test_the_order_keeps_its_own_copy_of_the_address(client: TestClient, shop) -> None:
    owner, buyer, order_id = _delivered_order(client, shop)
    place_id = client.get("/api/v1/saved-places", headers=buyer).json()[0]["id"]
    client.delete(f"/api/v1/saved-places/{place_id}", headers=buyer)

    mine = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    [theirs] = client.get(_orders_url(), headers=owner).json()["orders"]
    for order in (mine, theirs):
        assert order["fulfillment_type"] == "delivery"
        address = order["delivery_address"]
        assert (address["street"], address["house"]) == ("Navoiy", "12")
        assert address["contact_phone"] == "+998 90 123 45 67"
        # The buyer's own name for the place is not passed on.
        assert "Uy" not in address.values()
    # The shop no longer needs the address once the order arrived.
    assert _step(client, owner, order_id, "fulfilled") == 200
    [theirs] = client.get(_orders_url(), headers=owner).json()["orders"]
    assert theirs["delivery_address"] is None


def test_pickup_keeps_no_address_even_if_one_was_sent(client: TestClient, shop) -> None:
    _, buyer, _, _ = shop
    home = _place(client, buyer)
    pickup = {"fulfillment_type": "pickup", "saved_place_id": home}
    quote = _price(client, buyer, "quotes", **pickup).json()
    order_id = _order(client, buyer, quote, **pickup).json()["order_id"]
    order = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    assert (order["fulfillment_type"], order["delivery_address"]) == ("pickup", None)


def test_the_way_to_the_buyer(client: TestClient, shop) -> None:
    owner, buyer, order_id = _delivered_order(client, shop)
    assert _step(client, owner, order_id, "ready") == 200
    # "Come and get it" would be wrong for a delivery.
    assert "order_ready" not in _kinds(client, buyer)
    assert _step(client, owner, order_id, "out_for_delivery") == 200
    assert _kinds(client, buyer).count("order_out_for_delivery") == 1
    assert _step(client, owner, order_id, "ready") == 409
    assert _step(client, owner, order_id, "fulfilled") == 200
    assert "order_fulfilled" in _kinds(client, buyer)


def test_a_pickup_order_does_not_go_out(client: TestClient, shop) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)
    client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert _step(client, owner, order_id, "out_for_delivery") == 409


def test_the_shop_records_the_cash_once(client: TestClient, shop, engine: Engine) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)
    url = _decision_url(order_id, "cash-collected")
    assert client.post(url, headers=owner).status_code == 409
    client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert client.post(url).status_code == 401
    assert client.post(url, headers=buyer).status_code == 404
    first = client.post(url, headers=owner).json()
    assert (first["payment_status"], first["idempotent_replay"]) == ("paid", False)
    assert client.post(url, headers=owner).json()["idempotent_replay"] is True
    [order] = client.get(_orders_url(), headers=owner).json()["orders"]
    assert order["cash_collected_at"] is not None
    with Session(engine) as session:
        assert session.scalars(select(ConsumerOrder.cash_collected_by_user_id)).one() is not None


def test_a_new_buyer_has_at_most_two_open_orders(client: TestClient, shop) -> None:
    owner, buyer, _, _ = shop
    first = _place_bread_order(client, buyer)
    second = _place_bread_order(client, buyer)
    refused = _try_bread_order(client, buyer)
    assert (refused.status_code, refused.json()["code"]) == (400, "too_many_open_orders")
    # Another buyer is not affected, and a cancelled order frees a place.
    _place_bread_order(client, _sign_in(client, _WORKER))
    client.post(f"/api/v1/orders/{first}/cancel", headers=buyer)
    _place_bread_order(client, buyer)
    # After the first order arrived there is no limit.
    client.post(_decision_url(second, "acceptance"), headers=owner)
    assert _step(client, owner, second, "fulfilled") == 200
    _place_bread_order(client, buyer)
    _place_bread_order(client, buyer)


def test_deleting_the_account_removes_the_address(client: TestClient, shop, engine: Engine) -> None:
    owner, buyer, _ = _delivered_order(client, shop)
    deleted = client.delete("/api/v1/me", headers=buyer)
    assert deleted.status_code in (200, 204), deleted.text
    with Session(engine) as session:
        assert session.scalars(select(ConsumerOrder.delivery_address)).all() == [None]
    [order] = client.get(_orders_url(), headers=owner).json()["orders"]
    assert order["delivery_address"] is None
