"""Eskiz.uz SMS gateway for sign-in codes.

API (https://notify.eskiz.uz/api):

* ``POST /auth/login`` (form ``email``, ``password``) -> ``{"data": {"token": ...}}``.
  The token lasts about 30 days; it is kept in memory only and fetched again
  after a 401.
* ``POST /message/sms/send`` (form ``mobile_phone`` = ``998XXXXXXXXX`` without
  ``+``, ``message``, ``from``) with ``Authorization: Bearer <token>``.

Eskiz delivers only message texts approved in its cabinet, so the text comes
from ``QOSHNI_OTP_SMS_TEMPLATE`` and must match the approved template.

Nothing here logs the code, the message text, the token or the password.
A refused or failed send returns ``accepted=False``; the OTP service then
closes the challenge and the user sees "service unavailable".
"""

from __future__ import annotations

import asyncio
import logging

import httpx

from app.services.auth.otp_provider import OtpDeliveryResult

logger = logging.getLogger(__name__)

_UZ_PREFIX = "+998"
_UZ_E164_LENGTH = 13  # +998 and 9 digits


class EskizOtpDeliveryProvider:
    def __init__(
        self,
        *,
        base_url: str,
        email: str,
        password: str,
        sender: str,
        template: str,
        timeout_seconds: float = 15.0,
        transport: httpx.AsyncBaseTransport | None = None,
    ) -> None:
        self._base_url = base_url.rstrip("/")
        self._email = email
        self._password = password
        self._sender = sender
        self._template = template
        self._timeout = timeout_seconds
        self._transport = transport
        self._token: str | None = None
        self._lock = asyncio.Lock()

    def _client(self) -> httpx.AsyncClient:
        return httpx.AsyncClient(
            base_url=self._base_url,
            timeout=self._timeout,
            transport=self._transport,
        )

    async def _login(self, client: httpx.AsyncClient) -> str | None:
        response = await client.post(
            "/auth/login",
            data={"email": self._email, "password": self._password},
        )
        if response.status_code != 200:
            logger.warning("Eskiz login refused (HTTP %s)", response.status_code)
            return None
        try:
            token = response.json()["data"]["token"]
        except (ValueError, KeyError, TypeError):
            logger.warning("Eskiz login answered without a token")
            return None
        return token if isinstance(token, str) and token else None

    async def _token_for(self, client: httpx.AsyncClient, *, renew: bool) -> str | None:
        async with self._lock:
            if renew or self._token is None:
                self._token = await self._login(client)
            return self._token

    async def send_otp(
        self,
        *,
        phone_e164: str,
        purpose: str,
        code_length: int,
        code: str,
    ) -> OtpDeliveryResult:
        _ = (purpose, code_length)
        if not phone_e164.startswith(_UZ_PREFIX) or len(phone_e164) != _UZ_E164_LENGTH:
            # Eskiz delivers to Uzbek numbers only.
            return OtpDeliveryResult(accepted=False)
        form = {
            "mobile_phone": phone_e164[1:],
            "message": self._template.replace("{code}", code),
            "from": self._sender,
        }
        try:
            async with self._client() as client:
                for attempt in range(2):
                    token = await self._token_for(client, renew=attempt > 0)
                    if token is None:
                        return OtpDeliveryResult(accepted=False)
                    response = await client.post(
                        "/message/sms/send",
                        data=form,
                        headers={"Authorization": f"Bearer {token}"},
                    )
                    if response.status_code == 401 and attempt == 0:
                        continue
                    return self._result(response)
        except httpx.HTTPError as error:
            logger.warning("Eskiz request failed: %s", type(error).__name__)
        return OtpDeliveryResult(accepted=False)

    @staticmethod
    def _result(response: httpx.Response) -> OtpDeliveryResult:
        if response.status_code not in (200, 201):
            logger.warning("Eskiz refused the SMS (HTTP %s)", response.status_code)
            return OtpDeliveryResult(accepted=False)
        try:
            body = response.json()
        except ValueError:
            body = {}
        status = str(body.get("status", "")).lower() if isinstance(body, dict) else ""
        if status in {"error", "failed", "rejected"}:
            logger.warning("Eskiz refused the SMS (status %s)", status)
            return OtpDeliveryResult(accepted=False)
        reference = body.get("id") if isinstance(body, dict) else None
        return OtpDeliveryResult(
            accepted=True,
            provider_reference=str(reference) if reference is not None else None,
        )
