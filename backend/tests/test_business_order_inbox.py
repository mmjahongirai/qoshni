"""Owner order inbox: list, accept (stock is sold), reject, ownership and expiry."""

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
    url = f"sqlite:///{(tmp_path / 'inbox.db').as_posix()}"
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


def test_owner_sees_new_order_in_inbox(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 2)
    owner = _sign_in(client, _OWNER)

    listed = client.get(_orders_url("baraka-market"), headers=owner)

    assert listed.status_code == 200, listed.text
    orders = listed.json()["orders"]
    assert [o["order_id"] for o in orders] == [order_id]
    assert orders[0]["status"] == "pending_acceptance"
    assert orders[0]["total_minor"] == 16_000
    assert orders[0]["lines"][0]["catalog_item_stable_id"] == _BREAD
    assert orders[0]["lines"][0]["quantity"] == 2


def test_other_businesses_of_same_owner_do_not_see_the_order(client: TestClient) -> None:
    _place_bread_order(client, _sign_in(client, _BUYER), 1)
    owner = _sign_in(client, _OWNER)

    listed = client.get(_orders_url("samarkand-cafe"), headers=owner)

    assert listed.status_code == 200
    assert listed.json()["orders"] == []


def test_accept_sells_held_stock_once(client: TestClient, engine: Engine) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 2)
    assert _bread_balance(engine) == (100, 2)
    owner = _sign_in(client, _OWNER)

    accepted = client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)

    assert accepted.status_code == 200, accepted.text
    assert accepted.json()["status"] == "accepted"
    assert accepted.json()["idempotent_replay"] is False
    assert _bread_balance(engine) == (98, 0)
    with Session(engine) as session:
        statuses = session.scalars(select(InventoryReservation.status)).all()
    assert statuses == ["consumed"]

    again = client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)
    assert again.status_code == 200
    assert again.json()["idempotent_replay"] is True
    assert _bread_balance(engine) == (98, 0)


def test_accepted_order_cannot_be_rejected(client: TestClient) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 1)
    owner = _sign_in(client, _OWNER)
    client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)

    rejected = client.post(f"{_orders_url('baraka-market')}/{order_id}/rejection", headers=owner)

    assert rejected.status_code == 409
    assert rejected.json()["code"] == "invalid_transition"


def test_rejected_order_cannot_be_accepted_and_stock_returns(
    client: TestClient, engine: Engine
) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 3)
    owner = _sign_in(client, _OWNER)
    rejected = client.post(f"{_orders_url('baraka-market')}/{order_id}/rejection", headers=owner)
    assert rejected.status_code == 200
    assert _bread_balance(engine) == (100, 0)

    accepted = client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)

    assert accepted.status_code == 409
    assert accepted.json()["code"] == "invalid_transition"


def test_non_owner_gets_not_found(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 1)

    listed = client.get(_orders_url("baraka-market"), headers=buyer)
    accepted = client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=buyer)

    assert listed.status_code == 404
    assert accepted.status_code == 404
    assert _bread_balance(engine) == (100, 1)


def test_order_cannot_be_accepted_through_another_business(client: TestClient) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 1)
    owner = _sign_in(client, _OWNER)

    accepted = client.post(f"{_orders_url('samarkand-cafe')}/{order_id}/acceptance", headers=owner)

    assert accepted.status_code == 404


def test_order_whose_hold_expired_shows_expired_and_cannot_be_accepted(
    client: TestClient, engine: Engine
) -> None:
    order_id = _place_bread_order(client, _sign_in(client, _BUYER), 1)
    with Session(engine) as session:
        session.execute(
            update(InventoryReservation).values(expires_at=datetime.now(UTC) - timedelta(minutes=1))
        )
        session.commit()
    owner = _sign_in(client, _OWNER)

    listed = client.get(_orders_url("baraka-market"), headers=owner)
    accepted = client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)

    assert listed.json()["orders"][0]["status"] == "expired"
    assert accepted.status_code == 409
    assert _bread_balance(engine) == (100, 0)


def test_inbox_requires_sign_in(client: TestClient) -> None:
    assert client.get(_orders_url("baraka-market")).status_code == 401
