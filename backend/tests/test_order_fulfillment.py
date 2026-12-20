"""Shop marks accepted orders ready and handed over; the buyer is told each step."""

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


def _fulfill(client: TestClient, owner: dict[str, str], order_id: str, step: str, *, business: str = "baraka-market"):
    app_id = demo_application_id(business)
    return client.post(
        f"/api/v1/business/onboarding/applications/{app_id}/orders/{order_id}/fulfillment",
        headers=owner,
        json={"fulfillment_status": step},
    )


def _accepted_order(client: TestClient) -> tuple[dict[str, str], dict[str, str], str]:
    buyer = _sign_in(client, _BUYER)
    order_id = _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)
    accepted = client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert accepted.status_code == 200, accepted.text
    return buyer, owner, order_id


def _buyer_order(client: TestClient, buyer: dict[str, str], order_id: str) -> dict:
    response = client.get(f"/api/v1/orders/{order_id}", headers=buyer)
    assert response.status_code == 200, response.text
    return response.json()


def test_ready_then_fulfilled_tells_the_buyer_each_step(client: TestClient) -> None:
    buyer, owner, order_id = _accepted_order(client)

    ready = _fulfill(client, owner, order_id, "ready")
    assert ready.status_code == 200, ready.text
    assert ready.json()["fulfillment_status"] == "ready"
    assert ready.json()["idempotent_replay"] is False
    assert _buyer_order(client, buyer, order_id)["fulfillment_status"] == "ready"

    done = _fulfill(client, owner, order_id, "fulfilled")
    assert done.status_code == 200, done.text
    assert done.json()["fulfillment_status"] == "fulfilled"
    assert done.json()["status"] == "accepted"

    kinds = [n["kind"] for n in _inbox(client, buyer)["notifications"]]
    assert sorted(kinds) == ["order_accepted", "order_fulfilled", "order_ready"]
    for notice in _inbox(client, buyer)["notifications"]:
        assert notice["order_id"] == order_id


def test_handing_over_without_ready_step_is_allowed(client: TestClient) -> None:
    buyer, owner, order_id = _accepted_order(client)

    done = _fulfill(client, owner, order_id, "fulfilled")

    assert done.status_code == 200, done.text
    kinds = [n["kind"] for n in _inbox(client, buyer)["notifications"]]
    assert "order_fulfilled" in kinds
    assert "order_ready" not in kinds


def test_repeating_a_step_is_a_replay_without_second_notice(client: TestClient) -> None:
    buyer, owner, order_id = _accepted_order(client)
    _fulfill(client, owner, order_id, "ready")

    again = _fulfill(client, owner, order_id, "ready")

    assert again.status_code == 200, again.text
    assert again.json()["idempotent_replay"] is True
    kinds = [n["kind"] for n in _inbox(client, buyer)["notifications"]]
    assert kinds.count("order_ready") == 1


def test_steps_never_go_backwards(client: TestClient) -> None:
    _, owner, order_id = _accepted_order(client)
    _fulfill(client, owner, order_id, "fulfilled")

    back = _fulfill(client, owner, order_id, "ready")

    assert back.status_code == 409
    assert back.json()["code"] == "invalid_transition"


def test_order_must_be_accepted_first(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)
    pending_id = _place_bread_order(client, buyer)
    rejected_id = _place_bread_order(client, buyer)
    owner = _sign_in(client, _OWNER)
    client.post(_decision_url(rejected_id, "rejection"), headers=owner)

    for order_id in (pending_id, rejected_id):
        response = _fulfill(client, owner, order_id, "ready")
        assert response.status_code == 409, response.text
        assert response.json()["code"] == "invalid_transition"
    kinds = [n["kind"] for n in _inbox(client, buyer)["notifications"]]
    assert "order_ready" not in kinds


def test_only_ready_and_fulfilled_can_be_set(client: TestClient) -> None:
    _, owner, order_id = _accepted_order(client)

    for step in ("not_started", "in_progress"):
        response = _fulfill(client, owner, order_id, step)
        assert response.status_code == 422, response.text
        assert response.json()["code"] == "invalid_fulfillment_status"
    assert _fulfill(client, owner, order_id, "shipped").status_code == 422


def test_other_users_cannot_change_the_order(client: TestClient) -> None:
    buyer, owner, order_id = _accepted_order(client)

    as_buyer = _fulfill(client, buyer, order_id, "ready")
    other_business = _fulfill(client, owner, order_id, "ready", business="samarkand-cafe")

    assert as_buyer.status_code == 404
    assert other_business.status_code == 404
    assert _buyer_order(client, buyer, order_id)["fulfillment_status"] == "not_started"


def test_unknown_order_is_not_found(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    assert _fulfill(client, owner, str(uuid.uuid4()), "ready").status_code == 404


def test_requires_sign_in(client: TestClient) -> None:
    _, _, order_id = _accepted_order(client)
    assert _fulfill(client, {}, order_id, "ready").status_code == 401


def test_step_is_recorded_in_order_history(client: TestClient, engine: Engine) -> None:
    _, owner, order_id = _accepted_order(client)
    _fulfill(client, owner, order_id, "ready")

    from app.db.models.consumer_orders import ConsumerOrderStatusEvent

    with Session(engine) as session:
        reasons = session.scalars(
            select(ConsumerOrderStatusEvent.reason).where(
                ConsumerOrderStatusEvent.order_id == uuid.UUID(order_id)
            )
        ).all()
    assert "fulfillment_ready" in reasons
