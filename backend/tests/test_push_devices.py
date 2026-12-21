"""Push device tokens: register, move between accounts, forget."""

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
from app.db.models.identity import User
from app.db.models.push_devices import PushDeviceToken
from app.domain.push_devices import PUSH_TOKENS_PER_USER_MAX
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


_URL = "/api/v1/me/push-devices"
_TOKEN = "fcm-token-" + "a" * 140


def _tokens(engine: Engine) -> list[tuple[str, str, str]]:
    with Session(engine) as session:
        rows = session.scalars(select(PushDeviceToken).order_by(PushDeviceToken.token)).all()
        return [(str(row.user_id), row.token, row.platform) for row in rows]


def _user_id(engine: Engine, phone: str) -> str:
    with Session(engine) as session:
        return str(session.scalar(select(User.id).where(User.phone_e164 == phone)))


def test_register_stores_token_once(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)

    first = client.put(_URL, headers=buyer, json={"token": _TOKEN, "platform": "android"})
    again = client.put(_URL, headers=buyer, json={"token": _TOKEN, "platform": "android"})

    assert first.status_code == 204, first.text
    assert again.status_code == 204, again.text
    assert _tokens(engine) == [(_user_id(engine, _BUYER), _TOKEN, "android")]


def test_token_moves_to_the_account_that_signed_in_last(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    owner = _sign_in(client, _OWNER)
    client.put(_URL, headers=buyer, json={"token": _TOKEN, "platform": "web"})

    moved = client.put(_URL, headers=owner, json={"token": _TOKEN, "platform": "web"})

    assert moved.status_code == 204
    assert _tokens(engine) == [(_user_id(engine, _OWNER), _TOKEN, "web")]


def test_removal_forgets_only_own_token(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    owner = _sign_in(client, _OWNER)
    client.put(_URL, headers=buyer, json={"token": _TOKEN, "platform": "ios"})

    by_other = client.post(f"{_URL}/removal", headers=owner, json={"token": _TOKEN})
    assert by_other.status_code == 204
    assert len(_tokens(engine)) == 1

    by_owner = client.post(f"{_URL}/removal", headers=buyer, json={"token": _TOKEN})
    assert by_owner.status_code == 204
    assert _tokens(engine) == []


def test_keeps_only_most_recent_tokens_per_user(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    for index in range(PUSH_TOKENS_PER_USER_MAX + 2):
        response = client.put(
            _URL, headers=buyer, json={"token": f"device-{index:02d}", "platform": "android"}
        )
        assert response.status_code == 204

    kept = {token for _, token, _ in _tokens(engine)}
    assert len(kept) == PUSH_TOKENS_PER_USER_MAX
    assert f"device-{PUSH_TOKENS_PER_USER_MAX + 1:02d}" in kept


def test_rejects_bad_input(client: TestClient) -> None:
    buyer = _sign_in(client, _BUYER)

    bad = [
        {"token": "", "platform": "android"},
        {"token": "has space", "platform": "android"},
        {"token": "x" * 513, "platform": "android"},
        {"token": _TOKEN, "platform": "windows-phone"},
        {"token": _TOKEN},
        {"token": _TOKEN, "platform": "web", "extra": 1},
    ]
    for body in bad:
        assert client.put(_URL, headers=buyer, json=body).status_code == 422, body


def test_requires_sign_in(client: TestClient) -> None:
    assert client.put(_URL, json={"token": _TOKEN, "platform": "web"}).status_code == 401
    assert client.post(f"{_URL}/removal", json={"token": _TOKEN}).status_code == 401


def test_account_deletion_forgets_tokens(client: TestClient, engine: Engine) -> None:
    buyer = _sign_in(client, _BUYER)
    client.put(_URL, headers=buyer, json={"token": _TOKEN, "platform": "android"})

    deleted = client.delete("/api/v1/me", headers=buyer)

    assert deleted.status_code == 204, deleted.text
    assert _tokens(engine) == []
