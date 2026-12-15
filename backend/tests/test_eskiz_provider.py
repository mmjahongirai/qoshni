"""Eskiz SMS adapter: login, send, token renewal, refusals, settings wiring."""

from __future__ import annotations

import asyncio
import logging
from urllib.parse import parse_qs

import httpx
import pytest

from app.api.deps.auth import otp_delivery_provider_for
from app.core.config import Settings
from app.services.auth.eskiz_provider import EskizOtpDeliveryProvider
from app.services.auth.otp_provider import UnconfiguredOtpDeliveryProvider

_CODE = "482913"
_TEMPLATE = "QO'SHNI: kirish kodingiz {code}. Kodni hech kimga aytmang."


class _Gateway:
    """Fake Eskiz: records requests, answers like the real API."""

    def __init__(self) -> None:
        self.requests: list[httpx.Request] = []
        self.logins = 0
        self.valid_token = "tok-1"
        self.login_status = 200
        self.send_status = 200
        self.send_body: dict = {"id": "abc-1", "message": "Waiting for SMS provider", "status": "waiting"}
        self.raise_on_send: Exception | None = None

    def handler(self, request: httpx.Request) -> httpx.Response:
        self.requests.append(request)
        if request.url.path.endswith("/auth/login"):
            self.logins += 1
            if self.login_status != 200:
                return httpx.Response(self.login_status, json={"message": "invalid"})
            return httpx.Response(200, json={"message": "token_generated", "data": {"token": self.valid_token}})
        if request.url.path.endswith("/message/sms/send"):
            if self.raise_on_send is not None:
                raise self.raise_on_send
            if request.headers.get("Authorization") != f"Bearer {self.valid_token}":
                return httpx.Response(401, json={"message": "Expired"})
            return httpx.Response(self.send_status, json=self.send_body)
        return httpx.Response(404)

    def sends(self) -> list[dict[str, list[str]]]:
        return [
            parse_qs(r.content.decode())
            for r in self.requests
            if r.url.path.endswith("/message/sms/send")
        ]


def _provider(gateway: _Gateway) -> EskizOtpDeliveryProvider:
    return EskizOtpDeliveryProvider(
        base_url="https://notify.eskiz.test/api",
        email="owner@example.test",
        password="not-a-real-password",
        sender="4546",
        template=_TEMPLATE,
        transport=httpx.MockTransport(gateway.handler),
    )


def _send(provider: EskizOtpDeliveryProvider, phone: str = "+998901234567"):
    return asyncio.run(
        provider.send_otp(phone_e164=phone, purpose="sign_in", code_length=6, code=_CODE)
    )


def test_logs_in_then_sends_code_in_approved_text() -> None:
    gateway = _Gateway()

    result = _send(_provider(gateway))

    assert result.accepted is True
    assert result.provider_reference == "abc-1"
    login = parse_qs(gateway.requests[0].content.decode())
    assert login == {"email": ["owner@example.test"], "password": ["not-a-real-password"]}
    [sent] = gateway.sends()
    assert sent["mobile_phone"] == ["998901234567"]
    assert sent["from"] == ["4546"]
    assert sent["message"] == [_TEMPLATE.replace("{code}", _CODE)]


def test_token_is_reused_between_sends() -> None:
    gateway = _Gateway()
    provider = _provider(gateway)

    _send(provider)
    _send(provider)

    assert gateway.logins == 1
    assert len(gateway.sends()) == 2


def test_expired_token_is_renewed_once() -> None:
    gateway = _Gateway()
    provider = _provider(gateway)
    _send(provider)
    gateway.valid_token = "tok-2"

    result = _send(provider)

    assert result.accepted is True
    assert gateway.logins == 2


def test_wrong_credentials_are_not_accepted() -> None:
    gateway = _Gateway()
    gateway.login_status = 401

    result = _send(_provider(gateway))

    assert result.accepted is False
    assert gateway.sends() == []


def test_gateway_refusal_is_not_accepted() -> None:
    gateway = _Gateway()
    gateway.send_status = 400
    gateway.send_body = {"message": "Template not approved", "status": "error"}

    assert _send(_provider(gateway)).accepted is False


def test_error_status_in_ok_answer_is_not_accepted() -> None:
    gateway = _Gateway()
    gateway.send_body = {"status": "error", "message": "insufficient balance"}

    assert _send(_provider(gateway)).accepted is False


def test_network_failure_is_not_accepted() -> None:
    gateway = _Gateway()
    gateway.raise_on_send = httpx.ConnectTimeout("slow")

    assert _send(_provider(gateway)).accepted is False


@pytest.mark.parametrize("phone", ["+79161234567", "+99890123456", "+9989012345678"])
def test_only_uzbek_numbers_are_sent(phone: str) -> None:
    gateway = _Gateway()

    assert _send(_provider(gateway), phone).accepted is False
    assert gateway.requests == []


def test_nothing_secret_is_logged(caplog: pytest.LogCaptureFixture) -> None:
    gateway = _Gateway()
    gateway.send_status = 500
    caplog.set_level(logging.DEBUG)

    _send(_provider(gateway))

    text = caplog.text
    for secret in (_CODE, "not-a-real-password", "tok-1", "998901234567"):
        assert secret not in text


def _settings(**values) -> Settings:
    return Settings(_env_file=None, **values)


def test_default_settings_send_no_sms() -> None:
    assert isinstance(otp_delivery_provider_for(_settings()), UnconfiguredOtpDeliveryProvider)


def test_eskiz_settings_build_one_shared_provider() -> None:
    settings = _settings(
        otp_sms_provider="eskiz",
        eskiz_email="owner@example.test",
        eskiz_password="not-a-real-password",
    )

    first = otp_delivery_provider_for(settings)
    second = otp_delivery_provider_for(settings)

    assert isinstance(first, EskizOtpDeliveryProvider)
    assert first is second


def test_eskiz_requires_credentials() -> None:
    with pytest.raises(ValueError, match="QOSHNI_ESKIZ_EMAIL"):
        _settings(otp_sms_provider="eskiz")


def test_template_must_contain_the_code_once() -> None:
    with pytest.raises(ValueError, match="OTP_SMS_TEMPLATE"):
        _settings(
            otp_sms_provider="eskiz",
            eskiz_email="owner@example.test",
            eskiz_password="x",
            otp_sms_template="Kod yo'q",
        )


def test_gateway_url_must_be_https() -> None:
    with pytest.raises(ValueError, match="https"):
        _settings(
            otp_sms_provider="eskiz",
            eskiz_email="owner@example.test",
            eskiz_password="x",
            eskiz_base_url="http://notify.eskiz.uz/api",
        )
