"""Pre-launch test accounts: listed numbers sign in with a fixed OTP, without SMS."""

from __future__ import annotations

from collections.abc import Generator
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from pydantic import ValidationError
from sqlalchemy import create_engine
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.api.deps.auth import get_otp_delivery_provider
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.base import Base
from app.main import create_app
from app.services.auth.otp_provider import UnconfiguredOtpDeliveryProvider
from tests.support.fake_otp_provider import FakeOtpProvider

_DIGEST_KEY = "t" * 32
_TEST_PHONE = "+998900000001"
_OTHER_PHONE = "+998901234567"
_TEST_CODE = "246810"


@pytest.fixture
def engine(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    url = f"sqlite:///{(tmp_path / 'test_otp.db').as_posix()}"
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", _DIGEST_KEY)
    monkeypatch.setenv("QOSHNI_AUTH_OTP_REQUEST_MAX_PER_WINDOW", "3")
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", f"{_TEST_PHONE}, +998900000002")
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", _TEST_CODE)
    get_settings.cache_clear()
    engine = create_engine(url, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    yield engine
    engine.dispose()
    get_settings.cache_clear()


def _client(engine: Engine, provider: object) -> TestClient:
    factory = sessionmaker(bind=engine, autoflush=False, autocommit=False)

    def override_db() -> Generator[Session, None, None]:
        session = factory()
        try:
            yield session
        finally:
            session.close()

    application = create_app()
    application.dependency_overrides[get_db] = override_db
    application.dependency_overrides[get_otp_delivery_provider] = lambda: provider
    return TestClient(application)


def _challenge(client: TestClient, phone: str) -> object:
    return client.post("/api/v1/auth/otp/challenges", json={"phone": phone})


def _verify(client: TestClient, challenge_id: str, code: str) -> object:
    return client.post("/api/v1/auth/otp/verify", json={"challenge_id": challenge_id, "code": code})


def test_test_phone_signs_in_without_sms_gateway(engine: Engine) -> None:
    client = _client(engine, UnconfiguredOtpDeliveryProvider())

    created = _challenge(client, _TEST_PHONE)
    assert created.status_code == 202, created.text
    assert _TEST_CODE not in created.text

    verified = _verify(client, created.json()["challenge_id"], _TEST_CODE)
    assert verified.status_code == 200, verified.text
    assert verified.json()["token_type"] == "bearer"


def test_other_phones_still_need_the_sms_gateway(engine: Engine) -> None:
    client = _client(engine, UnconfiguredOtpDeliveryProvider())

    response = _challenge(client, _OTHER_PHONE)

    assert response.status_code == 503
    assert response.json()["error"]["code"] == "service_unavailable"


def test_test_phone_does_not_call_provider_and_other_phone_gets_random_code(engine: Engine) -> None:
    provider = FakeOtpProvider()
    client = _client(engine, provider)

    _challenge(client, _TEST_PHONE)
    assert provider.delivery_calls == 0

    other = _challenge(client, _OTHER_PHONE)
    assert provider.delivery_calls == 1
    assert provider.last_code is not None
    verified = _verify(client, other.json()["challenge_id"], provider.last_code)
    assert verified.status_code == 200, verified.text


def test_wrong_code_for_test_phone_is_rejected_and_locks(engine: Engine) -> None:
    client = _client(engine, UnconfiguredOtpDeliveryProvider())
    challenge_id = _challenge(client, _TEST_PHONE).json()["challenge_id"]

    wrong = _verify(client, challenge_id, "000000")
    assert wrong.status_code == 400
    assert wrong.json()["error"]["code"] == "code_incorrect"

    for _ in range(4):
        _verify(client, challenge_id, "000000")
    assert _verify(client, challenge_id, _TEST_CODE).json()["error"]["code"] == "challenge_locked"


def test_test_phone_is_still_rate_limited(engine: Engine) -> None:
    client = _client(engine, UnconfiguredOtpDeliveryProvider())

    for _ in range(3):
        assert _challenge(client, _TEST_PHONE).status_code == 202
    limited = _challenge(client, _TEST_PHONE)

    assert limited.status_code == 429


def test_disabled_by_default() -> None:
    settings = Settings()

    assert settings.test_otp_phones == frozenset()


@pytest.mark.parametrize(
    ("phones", "code"),
    [
        (_TEST_PHONE, None),
        (_TEST_PHONE, "12345"),
        (_TEST_PHONE, "12ab56"),
        ("998900000001", _TEST_CODE),
        (",".join(f"+99890000{i:04d}" for i in range(11)), _TEST_CODE),
    ],
)
def test_invalid_test_otp_config_rejected(
    monkeypatch: pytest.MonkeyPatch,
    phones: str,
    code: str | None,
) -> None:
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", phones)
    if code is not None:
        monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", code)

    with pytest.raises(ValidationError):
        Settings()


def test_code_is_not_exposed_in_settings_repr(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", _TEST_PHONE)
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", _TEST_CODE)

    assert _TEST_CODE not in repr(Settings())
