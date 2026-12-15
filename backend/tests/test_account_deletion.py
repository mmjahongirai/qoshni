"""Self-service account deletion: anonymise, revoke, cancel pending orders."""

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
from app.db.models.consumer_orders import ConsumerOrder, InventoryReservation
from app.db.models.identity import AuthSession, OtpChallenge, User
from app.db.models.notifications import UserNotification
from app.db.models.profile import UserPreferences, UserProfile
from app.db.models.saved_places import UserSavedPlace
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
    url = f"sqlite:///{(tmp_path / 'account_deletion.db').as_posix()}"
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


def _user(engine: Engine, phone: str) -> User | None:
    with Session(engine) as session:
        user = session.scalar(select(User).where(User.phone_e164 == phone))
        if user is not None:
            session.expunge(user)
        return user


def _count(engine: Engine, model, **where) -> int:
    with Session(engine) as session:
        query = select(model)
        for column, value in where.items():
            query = query.where(getattr(model, column) == value)
        return len(session.scalars(query).all())


def test_delete_anonymises_and_revokes(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    place = client.post(
        "/api/v1/saved-places",
        headers=buyer,
        json={"label": "Uy", "latitude": 41.3, "longitude": 69.2},
    )
    assert place.status_code == 201, place.text
    user = _user(engine, _BUYER)
    assert user is not None
    assert _count(engine, UserSavedPlace, user_id=user.id) == 1
    assert _count(engine, UserProfile, user_id=user.id) == 1

    deleted = client.delete("/api/v1/me", headers=buyer)

    assert deleted.status_code == 204, deleted.text
    assert _user(engine, _BUYER) is None
    with Session(engine) as session:
        row = session.get(User, user.id)
        assert row is not None
        assert row.status == "disabled"
        assert not row.phone_e164.startswith("+")
        assert row.phone_verified_at is None
        sessions = session.scalars(select(AuthSession).where(AuthSession.user_id == user.id)).all()
        assert sessions and all(s.revoked_at is not None for s in sessions)
    assert _count(engine, UserProfile, user_id=user.id) == 0
    assert _count(engine, UserPreferences, user_id=user.id) == 0
    assert _count(engine, UserSavedPlace, user_id=user.id) == 0
    assert _count(engine, OtpChallenge, phone_e164=_BUYER) == 0


def test_old_token_stops_working(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    assert client.delete("/api/v1/me", headers=buyer).status_code == 204

    assert client.get("/api/v1/me/profile", headers=buyer).status_code == 401
    assert client.get("/api/v1/orders", headers=buyer).status_code == 401
    assert client.delete("/api/v1/me", headers=buyer).status_code == 401


def test_same_phone_can_sign_up_again_as_new_account(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    _place_bread_order(client, buyer, 1)
    old = _user(engine, _BUYER)
    assert client.delete("/api/v1/me", headers=buyer).status_code == 204

    again = _sign_in(client, _BUYER)

    new = _user(engine, _BUYER)
    assert new is not None and old is not None
    assert new.id != old.id
    assert client.get("/api/v1/orders", headers=again).json()["orders"] == []


def test_pending_orders_are_cancelled_and_stock_released(
    client: TestClient, engine: Engine
) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 3)
    assert _bread_balance(engine) == (100, 3)

    assert client.delete("/api/v1/me", headers=buyer).status_code == 204

    assert _bread_balance(engine) == (100, 0)
    with Session(engine) as session:
        order = session.get(ConsumerOrder, uuid.UUID(order_id))
        assert order is not None
        assert order.status == "cancelled"


def test_accepted_orders_stay_in_shop_history(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 2)
    owner = _sign_in(client, _OWNER)
    client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)

    assert client.delete("/api/v1/me", headers=buyer).status_code == 204

    inbox = client.get(_orders_url("baraka-market"), headers=owner).json()["orders"]
    assert [(o["order_id"], o["status"]) for o in inbox] == [(order_id, "accepted")]


def test_buyer_notifications_are_removed(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 1)
    owner = _sign_in(client, _OWNER)
    client.post(f"{_orders_url('baraka-market')}/{order_id}/acceptance", headers=owner)
    user = _user(engine, _BUYER)
    assert user is not None
    assert _count(engine, UserNotification, recipient_user_id=user.id) >= 1

    assert client.delete("/api/v1/me", headers=buyer).status_code == 204

    assert _count(engine, UserNotification, recipient_user_id=user.id) == 0


def test_business_owner_is_refused(client: TestClient, engine: Engine) -> None:
    owner = _sign_in(client, _OWNER)

    refused = client.delete("/api/v1/me", headers=owner)

    assert refused.status_code == 409
    assert refused.json()["error"]["code"] == "owns_business"
    still = _user(engine, _OWNER)
    assert still is not None and still.status == "active"
    assert client.get("/api/v1/me/profile", headers=owner).status_code == 200


def test_delete_requires_sign_in(client: TestClient) -> None:
    assert client.delete("/api/v1/me").status_code == 401
