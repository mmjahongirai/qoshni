"""Request limits, crash answers, the SMS budget and the uptime check."""

from __future__ import annotations

import asyncio
import logging

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import Session

from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.core.rate_limit import FixedWindowCounter, Limit
from app.db.base import Base
from app.domain.identity import OtpPurpose
from app.main import create_app
from app.services.auth.errors import AuthServiceError, AuthServiceErrorCode
from app.services.auth.otp_provider import OtpDeliveryResult
from app.services.auth.otp_service import request_otp_challenge

_ORIGIN = "https://app.example.com"
_OTP = "/api/v1/auth/otp/challenges"


def _app(monkeypatch: pytest.MonkeyPatch, **env: str):
    values = {
        "QOSHNI_ENVIRONMENT": "production",
        "QOSHNI_MALWARE_SCANNER_PROVIDER": "clamav",
        "QOSHNI_CORS_ALLOWED_ORIGINS": _ORIGIN,
        "QOSHNI_CLIENT_IP_HEADER": "cf-connecting-ip",
        **env,
    }
    for name, value in values.items():
        monkeypatch.setenv(name, value)
    get_settings.cache_clear()
    application = create_app()
    application.dependency_overrides[get_db] = lambda: None
    return application


def _post(client: TestClient, path: str, ip: str = "1.1.1.1", **headers: str):
    return client.post(path, json={}, headers={"cf-connecting-ip": ip, "Origin": _ORIGIN, **headers})


def test_code_requests_are_limited_per_address(monkeypatch: pytest.MonkeyPatch) -> None:
    client = TestClient(_app(monkeypatch, QOSHNI_RATE_LIMIT_OTP_REQUESTS_PER_IP="2"))

    assert [_post(client, _OTP).status_code for _ in range(2)] == [422, 422]
    refused = _post(client, _OTP)

    assert refused.status_code == 429
    assert refused.json()["error"]["code"] == "rate_limited"
    assert 0 < int(refused.headers["retry-after"]) <= 900
    # A browser can read the answer.
    assert refused.headers["access-control-allow-origin"] == _ORIGIN
    # A made-up X-Forwarded-For does not help, another real address is free.
    assert _post(client, _OTP, **{"X-Forwarded-For": "9.9.9.9"}).status_code == 429
    assert _post(client, _OTP + "/").status_code == 429
    assert _post(client, _OTP, ip="2.2.2.2").status_code == 422


def test_writes_are_limited_per_account_but_reads_are_not(monkeypatch: pytest.MonkeyPatch) -> None:
    client = TestClient(_app(monkeypatch, QOSHNI_RATE_LIMIT_WRITES_PER_TOKEN="1"))

    first = _post(client, "/api/v1/nothing", Authorization="Bearer a")
    second = _post(client, "/api/v1/nothing", Authorization="Bearer a")
    other = _post(client, "/api/v1/nothing", Authorization="Bearer b")
    read = client.get("/api/v1/health", headers={"Authorization": "Bearer a"})

    assert [first.status_code, second.status_code, other.status_code] == [404, 429, 404]
    assert read.status_code == 200


def test_payment_providers_are_never_limited(monkeypatch: pytest.MonkeyPatch) -> None:
    client = TestClient(_app(monkeypatch, QOSHNI_RATE_LIMIT_WRITES_PER_IP="1"))
    path = "/api/v1/payments/providers/unknown"

    assert {_post(client, path).status_code for _ in range(4)} == {404}


def test_window_ends_and_memory_stays_bounded(monkeypatch: pytest.MonkeyPatch) -> None:
    now = [0.0]
    counter = FixedWindowCounter(lambda: now[0])
    limit = Limit("x", 1, 60)

    assert counter.hit(limit, "a") is None
    assert counter.hit(limit, "a") == 60
    now[0] = 60.0
    assert counter.hit(limit, "a") is None

    monkeypatch.setattr("app.core.rate_limit._MAX_COUNTERS", 3)
    for key in "bcdef":
        assert counter.hit(limit, key) is None
    assert len(counter._counters) <= 3


def test_crash_gives_a_readable_500_without_details(
    monkeypatch: pytest.MonkeyPatch, caplog: pytest.LogCaptureFixture
) -> None:
    application = _app(monkeypatch)

    @application.get("/api/v1/boom/{phone}")
    def boom(phone: str) -> None:
        raise RuntimeError("inner detail")

    with caplog.at_level(logging.WARNING):
        response = TestClient(application).get(
            "/api/v1/boom/998901234567", headers={"Origin": _ORIGIN}
        )

    assert response.status_code == 500
    assert "inner detail" not in response.text
    assert response.json()["error"]["request_id"] == response.headers["x-request-id"]
    assert response.headers["access-control-allow-origin"] == _ORIGIN
    messages = " ".join(record.getMessage() for record in caplog.records)
    assert "/api/v1/boom/{phone}" in messages
    assert "998901234567" not in messages


def test_readiness_needs_the_database(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setenv("RENDER_GIT_COMMIT", "0123456789abcdef")
    client = TestClient(_app(monkeypatch))

    without = client.get("/api/v1/health/ready")
    monkeypatch.setattr(
        "app.api.routes.health.get_engine", lambda settings: create_engine("sqlite://")
    )
    with_database = client.get("/api/v1/health/ready")

    assert (without.status_code, without.json()["status"]) == (503, "unavailable")
    assert with_database.status_code == 200
    assert with_database.json() == {"status": "ok", "release": "0123456"}


class _CountingProvider:
    sent = 0

    async def send_otp(self, **_: object) -> OtpDeliveryResult:
        self.sent += 1
        return OtpDeliveryResult(accepted=True)


def test_sms_total_per_hour_stops_but_test_numbers_still_sign_in() -> None:
    engine = create_engine("sqlite://")
    Base.metadata.create_all(engine)
    provider = _CountingProvider()
    settings = Settings(
        _env_file=None,
        auth_secret_digest_key="k" * 48,
        auth_otp_sms_max_per_hour=2,
        auth_test_otp_phones="+998900000009",
        auth_test_otp_code="000000",
    )

    def ask(session: Session, phone: str):
        return asyncio.run(
            request_otp_challenge(
                session, settings, provider, phone_e164=phone, purpose=OtpPurpose.SIGN_IN
            )
        )

    with Session(engine) as session:
        ask(session, "+998900000009")
        ask(session, "+998901111111")
        ask(session, "+998902222222")
        refused = ask(session, "+998903333333")
        test_number = ask(session, "+998900000009")

    assert isinstance(refused, AuthServiceError)
    assert refused.code is AuthServiceErrorCode.RATE_LIMITED
    assert not isinstance(test_number, AuthServiceError)
    assert provider.sent == 2
