"""Buyer "My orders": own orders only, newest first, statuses follow the shop."""

from __future__ import annotations

import uuid
from collections.abc import Generator
from datetime import UTC, datetime, timedelta
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, select, update
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import get_settings
from app.core.database import get_db
from app.db.base import Base
from app.db.models.consumer_catalog import ConsumerCatalogInventory, ConsumerCatalogItem
from app.db.models.consumer_orders import InventoryReservation
from app.main import create_app
from app.services.demo_catalog.seed import (
    demo_application_id,
    demo_business_stable_id,
    seed_demo_catalog,
)

_BUYER = "+998900000001"
_OWNER = "+998900000002"
_CODE = "112358"
_BREAD = "baraka-fresh-bread"


@pytest.fixture
def engine(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    url = f"sqlite:///{(tmp_path / 'buyer_orders.db').as_posix()}"
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", "i" * 32)
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", f"{_BUYER},{_OWNER}")
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", _CODE)
    monkeypatch.setenv("QOSHNI_CONSUMER_CATALOG_ENABLED", "true")
    get_settings.cache_clear()
    engine = create_engine(url, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    with Session(engine) as session:
        seed_demo_catalog(
            session,
            owner_phone_e164=_OWNER,
            opening_stock=100,
            now=datetime.now(UTC),
        )
        session.commit()
    yield engine
    engine.dispose()
    get_settings.cache_clear()


@pytest.fixture
def client(engine: Engine) -> Generator[TestClient, None, None]:
    factory = sessionmaker(bind=engine, autoflush=False, autocommit=False)

    def override_db() -> Generator[Session, None, None]:
        session = factory()
        try:
            yield session
        finally:
            session.close()

    application = create_app()
    application.dependency_overrides[get_db] = override_db
    yield TestClient(application)
    application.dependency_overrides.clear()


def _sign_in(client: TestClient, phone: str) -> dict[str, str]:
    challenge = client.post("/api/v1/auth/otp/challenges", json={"phone": phone})
    assert challenge.status_code == 202, challenge.text
    verified = client.post(
        "/api/v1/auth/otp/verify",
        json={"challenge_id": challenge.json()["challenge_id"], "code": _CODE},
    )
    assert verified.status_code == 200, verified.text
    return {"Authorization": f"Bearer {verified.json()['access_token']}"}


def _place_bread_order(client: TestClient, buyer: dict[str, str], quantity: int) -> str:
    lines = [
        {
            "business_stable_id": demo_business_stable_id("baraka-market"),
            "catalog_item_stable_id": _BREAD,
            "quantity": quantity,
        }
    ]
    quote = client.post(
        "/api/v1/checkout/quotes",
        headers=buyer,
        json={"fulfillment_type": "pickup", "lines": lines},
    )
    assert quote.status_code == 200, quote.text
    order = client.post(
        "/api/v1/orders",
        headers={**buyer, "Idempotency-Key": str(uuid.uuid4())},
        json={
            "fulfillment_type": "pickup",
            "checkout_correlation_id": f"inbox-{uuid.uuid4()}",
            "server_quote_id": quote.json()["quote_id"],
            "server_quote_revision": quote.json()["pricing_revision"],
            "lines": lines,
        },
    )
    assert order.status_code == 200, order.text
    return order.json()["order_id"]


def _orders_url(business_key: str) -> str:
    return f"/api/v1/business/onboarding/applications/{demo_application_id(business_key)}/orders"


def _bread_balance(engine: Engine) -> tuple[int, int]:
    with Session(engine) as session:
        item = session.scalar(
            select(ConsumerCatalogItem).where(ConsumerCatalogItem.catalog_item_stable_id == _BREAD)
        )
        assert item is not None
        balance = session.get(ConsumerCatalogInventory, item.id)
        assert balance is not None
        return balance.quantity_on_hand, balance.reserved_quantity


def test_buyer_sees_own_order_with_shop_name(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 2)

    listed = client.get("/api/v1/orders", headers=buyer)

    assert listed.status_code == 200, listed.text
    orders = listed.json()["orders"]
    assert [o["order_id"] for o in orders] == [order_id]
    assert orders[0]["status"] == "pending_acceptance"
    assert orders[0]["total_minor"] == 16_000
    assert orders[0]["business_display_name"] == "Namuna — Baraka Market"
    assert orders[0]["lines"][0]["title_snapshot"] == "Namuna — qishloq noni"
    assert orders[0]["lines"][0]["quantity"] == 2


def test_list_is_newest_first(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    first = _place_bread_order(client, buyer, 1)
    second = _place_bread_order(client, buyer, 1)

    orders = client.get("/api/v1/orders", headers=buyer).json()["orders"]

    assert {o["order_id"] for o in orders} == {first, second}
    created = [o["created_at"] for o in orders]
    assert created == sorted(created, reverse=True)


def test_limit_is_respected_and_bounded(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    _place_bread_order(client, buyer, 1)
    _place_bread_order(client, buyer, 1)

    assert len(client.get("/api/v1/orders?limit=1", headers=buyer).json()["orders"]) == 1
    assert client.get("/api/v1/orders?limit=0", headers=buyer).status_code == 422
    assert client.get("/api/v1/orders?limit=101", headers=buyer).status_code == 422


def test_other_users_do_not_see_the_order(client: TestClient) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 1)
    owner = _sign_in(client, _OWNER)

    assert client.get("/api/v1/orders", headers=owner).json()["orders"] == []
    detail = client.get(f"/api/v1/orders/{order_id}", headers=owner)
    assert detail.status_code == 404
    assert detail.json()["code"] == "not_found"


def test_detail_returns_own_order(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 3)

    detail = client.get(f"/api/v1/orders/{order_id}", headers=buyer)

    assert detail.status_code == 200, detail.text
    assert detail.json()["order_id"] == order_id
    assert detail.json()["total_minor"] == 24_000


def test_unknown_order_is_not_found(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    assert client.get(f"/api/v1/orders/{uuid.uuid4()}", headers=buyer).status_code == 404


def test_status_follows_owner_decision(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    accepted_id = _place_bread_order(client, buyer, 1)
    rejected_id = _place_bread_order(client, buyer, 1)
    owner = _sign_in(client, _OWNER)
    client.post(f"{_orders_url('baraka-market')}/{accepted_id}/acceptance", headers=owner)
    client.post(f"{_orders_url('baraka-market')}/{rejected_id}/rejection", headers=owner)

    statuses = {
        o["order_id"]: o["status"]
        for o in client.get("/api/v1/orders", headers=buyer).json()["orders"]
    }

    assert statuses == {accepted_id: "accepted", rejected_id: "rejected"}


def test_cancelled_order_shows_cancelled(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 1)
    assert client.post(f"/api/v1/orders/{order_id}/cancel", headers=buyer).status_code == 200

    detail = client.get(f"/api/v1/orders/{order_id}", headers=buyer)

    assert detail.json()["status"] == "cancelled"


def test_order_whose_hold_expired_shows_expired(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    _place_bread_order(client, buyer, 1)
    with Session(engine) as session:
        session.execute(
            update(InventoryReservation).values(expires_at=datetime.now(UTC) - timedelta(minutes=1))
        )
        session.commit()

    orders = client.get("/api/v1/orders", headers=buyer).json()["orders"]

    assert orders[0]["status"] == "expired"
    assert _bread_balance(engine) == (100, 0)


def test_orders_require_sign_in(client: TestClient) -> None:
    assert client.get("/api/v1/orders").status_code == 401
    assert client.get(f"/api/v1/orders/{uuid.uuid4()}").status_code == 401
