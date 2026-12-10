"""In-app notifications written by order events, and the notifications API."""

from __future__ import annotations

import uuid
from collections.abc import Generator
from datetime import UTC, datetime, timedelta
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, func, select, update
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import get_settings
from app.core.database import get_db
from app.db.base import Base
from app.db.models.consumer_orders import InventoryReservation
from app.db.models.notifications import UserNotification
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
    url = f"sqlite:///{(tmp_path / 'notifications.db').as_posix()}"
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", "n" * 32)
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


def _place_bread_order(client: TestClient, buyer: dict[str, str], quantity: int = 1) -> str:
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
            "checkout_correlation_id": f"notify-{uuid.uuid4()}",
            "server_quote_id": quote.json()["quote_id"],
            "server_quote_revision": quote.json()["pricing_revision"],
            "lines": lines,
        },
    )
    assert order.status_code == 200, order.text
    return order.json()["order_id"]


def _decision_url(order_id: str, decision: str) -> str:
    app_id = demo_application_id("baraka-market")
    return f"/api/v1/business/onboarding/applications/{app_id}/orders/{order_id}/{decision}"


def _inbox(client: TestClient, who: dict[str, str]) -> dict:
    response = client.get("/api/v1/notifications", headers=who)
    assert response.status_code == 200, response.text
    return response.json()


def test_new_order_notifies_the_owner_only(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer, 2)
    owner = _sign_in(client, _OWNER)

    owner_inbox = _inbox(client, owner)

    assert owner_inbox["unread_count"] == 1
    [notice] = owner_inbox["notifications"]
    assert notice["kind"] == "order_placed"
    assert notice["order_id"] == order_id
    assert notice["business_application_id"] == str(demo_application_id("baraka-market"))
    assert "Baraka Market" in notice["business_title"]
    assert notice["total_minor"] == 16_000
    assert notice["currency_code"] == "UZS"
    assert notice["read_at"] is None
    assert _inbox(client, buyer) == {"notifications": [], "unread_count": 0}


def test_accept_notifies_the_buyer_once(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)

    assert client.post(_decision_url(order_id, "acceptance"), headers=owner).status_code == 200
    assert client.post(_decision_url(order_id, "acceptance"), headers=owner).status_code == 200

    kinds = [n["kind"] for n in _inbox(client, buyer)["notifications"]]
    assert kinds == ["order_accepted"]
    with Session(engine) as session:
        total = session.scalar(select(func.count()).select_from(UserNotification))
    assert total == 2  # owner: placed, buyer: accepted


def test_reject_notifies_the_buyer(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)

    assert client.post(_decision_url(order_id, "rejection"), headers=owner).status_code == 200

    [notice] = _inbox(client, buyer)["notifications"]
    assert notice["kind"] == "order_rejected"
    assert notice["order_id"] == order_id
    assert "Baraka Market" in notice["business_title"]


def test_buyer_cancel_notifies_the_owner(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer)

    cancelled = client.post(f"/api/v1/orders/{order_id}/cancel", headers=buyer)
    assert cancelled.status_code == 200, cancelled.text

    owner = _sign_in(client, _OWNER)
    kinds = [n["kind"] for n in _inbox(client, owner)["notifications"]]
    assert sorted(kinds) == ["order_cancelled", "order_placed"]
    assert _inbox(client, buyer)["notifications"] == []


def test_expired_hold_notifies_the_buyer_when_they_open_notifications(
    client: TestClient, engine: Engine
) -> None:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer)
    with Session(engine) as session:
        session.execute(
            update(InventoryReservation).values(expires_at=datetime.now(UTC) - timedelta(minutes=1))
        )
        session.commit()

    [notice] = _inbox(client, buyer)["notifications"]

    assert notice["kind"] == "order_expired"
    assert notice["order_id"] == order_id
    # A second read sweeps again but writes nothing new.
    assert len(_inbox(client, buyer)["notifications"]) == 1


def test_mark_read_and_mark_all_read(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    _place_bread_order(client, buyer)
    _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)
    first, second = _inbox(client, owner)["notifications"]

    marked = client.post(f"/api/v1/notifications/{first['notification_id']}/read", headers=owner)
    assert marked.status_code == 200
    assert marked.json()["read_at"] is not None
    assert _inbox(client, owner)["unread_count"] == 1
    again = client.post(f"/api/v1/notifications/{first['notification_id']}/read", headers=owner)
    assert again.json()["read_at"] == marked.json()["read_at"]

    unread = client.get("/api/v1/notifications?unread_only=true", headers=owner).json()
    assert [n["notification_id"] for n in unread["notifications"]] == [
        second["notification_id"]
    ]

    all_read = client.post("/api/v1/notifications/read-all", headers=owner)
    assert all_read.json() == {"marked": 1, "unread_count": 0}


def test_cannot_read_someone_elses_notification(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)
    [notice] = _inbox(client, owner)["notifications"]

    stolen = client.post(f"/api/v1/notifications/{notice['notification_id']}/read", headers=buyer)
    missing = client.post(f"/api/v1/notifications/{uuid.uuid4()}/read", headers=owner)

    assert stolen.status_code == 404
    assert missing.status_code == 404
    assert _inbox(client, owner)["unread_count"] == 1


def test_notifications_require_sign_in(client: TestClient) -> None:
    assert client.get("/api/v1/notifications").status_code == 401
    assert client.post("/api/v1/notifications/read-all").status_code == 401
