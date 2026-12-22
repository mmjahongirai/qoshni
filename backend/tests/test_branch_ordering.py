"""Buyers choose a branch, and a closed branch takes no orders."""

from __future__ import annotations

import uuid
from datetime import UTC, datetime

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import func, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.api.routes import consumer_catalog as catalog_routes
from app.api.routes import orders as order_routes
from app.db.models.consumer_orders import ConsumerOrder, InventoryReservation
from app.services.demo_catalog.seed import demo_business_stable_id
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _OWNER,
    _branch,
    _business_id,
    _place_bread_order,
    _sign_in,
    _try_bread_order,
    client,
    engine,
)

_BRANCHES_URL = f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/branches"
# 2027-01-04 is a Monday; Tashkent is UTC+5.
_MONDAY_NOON = datetime(2027, 1, 4, 7, 0, tzinfo=UTC)
_MONDAY_LATE = datetime(2027, 1, 4, 16, 0, tzinfo=UTC)


@pytest.fixture
def at(monkeypatch: pytest.MonkeyPatch):
    def freeze(moment: datetime) -> None:
        monkeypatch.setattr(order_routes, "utc_now", lambda: moment)
        monkeypatch.setattr(catalog_routes, "utc_now", lambda: moment)

    return freeze


def _nine_to_six(client: TestClient, owner: dict, business_id: str, branch_id: str) -> None:
    saved = client.put(
        f"/api/v1/business/{business_id}/branches/{branch_id}/hours",
        headers=owner,
        json={
            "weekly": [
                {"weekday": day, "is_closed": False, "opens_at": "09:00", "closes_at": "18:00"}
                for day in range(1, 8)
            ]
        },
    )
    assert saved.status_code == 200, saved.text


def _set_status(client: TestClient, owner: dict, business_id: str, branch_id: str, status: str):
    changed = client.patch(
        f"/api/v1/business/{business_id}/branches/{branch_id}",
        headers=owner,
        json={"status": status},
    )
    assert changed.status_code == 200, changed.text


def _refused(response) -> str:
    assert response.status_code == 400, response.text
    return response.json()["code"]


def test_branch_list_needs_sign_in_and_a_known_business(client: TestClient) -> None:
    assert client.get(_BRANCHES_URL).status_code == 401
    buyer = _sign_in(client, _BUYER)
    unknown = f"/api/v1/catalog/businesses/business:onboarding:{uuid.uuid4()}/branches"
    assert client.get(unknown, headers=buyer).status_code == 404


def test_business_without_branches_still_takes_orders(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    assert client.get(_BRANCHES_URL, headers=buyer).json() == {
        "accepts_orders": True,
        "branches": [],
    }
    _place_bread_order(client, buyer)
    stranger = _try_bread_order(client, buyer, branch_id=str(uuid.uuid4()))
    assert _refused(stranger) == "branch_unavailable"


def test_single_branch_is_used_without_asking(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    _branch(client, owner, _business_id(client, owner), "Chilonzor")
    order_id = _place_bread_order(client, buyer)
    order = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    assert order["branch_name"] == "Chilonzor"
    assert order["branch_address"] == "Toshkent, Chilonzor 9"


def test_several_branches_need_a_choice_from_this_business(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    market = _business_id(client, owner)
    _branch(client, owner, market, "Chilonzor")
    second = _branch(client, owner, market, "Yunusobod")
    foreign = _branch(client, owner, _business_id(client, owner, "samarkand-cafe"), "Kafe")

    assert _refused(_try_bread_order(client, buyer)) == "branch_required"
    assert _refused(_try_bread_order(client, buyer, branch_id=foreign)) == "branch_unavailable"
    order_id = _place_bread_order(client, buyer, branch_id=second)
    order = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    assert order["branch_name"] == "Yunusobod"


def test_closed_branch_refuses_and_says_when_it_opens(
    client: TestClient, engine: Engine, at
) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    market = _business_id(client, owner)
    _nine_to_six(client, owner, market, _branch(client, owner, market, "Chilonzor"))

    at(_MONDAY_LATE)
    listed = client.get(_BRANCHES_URL, headers=buyer).json()
    assert listed["accepts_orders"] is False
    branch = listed["branches"][0]
    assert (branch["is_open_now"], branch["accepts_orders"]) == (False, False)
    assert (branch["next_open_day"], branch["next_open_time"], branch["next_open_in_days"]) == (
        "2027-01-05",
        "09:00",
        1,
    )
    assert _refused(_try_bread_order(client, buyer)) == "branch_closed"
    with Session(engine) as session:
        assert session.scalar(select(func.count()).select_from(ConsumerOrder)) == 0
        assert session.scalar(select(func.count()).select_from(InventoryReservation)) == 0

    at(_MONDAY_NOON)
    branch = client.get(_BRANCHES_URL, headers=buyer).json()["branches"][0]
    assert (branch["is_open_now"], branch["next_open_day"]) == (True, None)
    _place_bread_order(client, buyer)


def test_paused_and_inactive_branches(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    market = _business_id(client, owner)
    branch_id = _branch(client, owner, market, "Chilonzor")

    _set_status(client, owner, market, branch_id, "temporarily_closed")
    branch = client.get(_BRANCHES_URL, headers=buyer).json()["branches"][0]
    assert (branch["accepts_orders"], branch["next_open_day"]) == (False, None)
    assert _refused(_try_bread_order(client, buyer)) == "branch_closed"

    _set_status(client, owner, market, branch_id, "inactive")
    assert client.get(_BRANCHES_URL, headers=buyer).json() == {
        "accepts_orders": False,
        "branches": [],
    }
    assert _refused(_try_bread_order(client, buyer)) == "branch_unavailable"


def test_retry_after_closing_returns_the_order_already_placed(client: TestClient, at) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    market = _business_id(client, owner)
    branch_id = _branch(client, owner, market, "Chilonzor")
    _nine_to_six(client, owner, market, branch_id)
    lines = [
        {
            "business_stable_id": demo_business_stable_id("baraka-market"),
            "catalog_item_stable_id": "baraka-fresh-bread",
            "quantity": 1,
        }
    ]
    quote = client.post(
        "/api/v1/checkout/quotes",
        headers=buyer,
        json={"fulfillment_type": "pickup", "lines": lines},
    ).json()
    request = {
        "headers": {**buyer, "Idempotency-Key": "one-key"},
        "json": {
            "fulfillment_type": "pickup",
            "checkout_correlation_id": "retry",
            "server_quote_id": quote["quote_id"],
            "server_quote_revision": quote["pricing_revision"],
            "lines": lines,
            "branch_id": branch_id,
        },
    }
    at(_MONDAY_NOON)
    first = client.post("/api/v1/orders", **request)
    assert first.status_code == 200, first.text
    at(_MONDAY_LATE)
    again = client.post("/api/v1/orders", **request)
    assert again.status_code == 200, again.text
    assert again.json()["idempotent_replay"] is True
    assert again.json()["order_id"] == first.json()["order_id"]
