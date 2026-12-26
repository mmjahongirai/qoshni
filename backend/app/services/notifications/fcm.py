"""Firebase Cloud Messaging, HTTP v1.

The service account signs a short statement; Google exchanges it for an access
token that lasts an hour. Nothing here logs the key, the access token, a device
token or the text of a message.
"""

from __future__ import annotations

import base64
import json
import logging
import time
from collections.abc import Callable
from enum import StrEnum

import httpx

from app.domain.push_account import ServiceAccount

logger = logging.getLogger(__name__)

_TOKEN_URL = "https://oauth2.googleapis.com/token"
_SCOPE = "https://www.googleapis.com/auth/firebase.messaging"
_RENEW_BEFORE_SECONDS = 60
_TIMEOUT_SECONDS = 10.0


class PushResult(StrEnum):
    SENT = "sent"
    FAILED = "failed"
    # The app was removed from the device, or its token was replaced.
    TOKEN_GONE = "token_gone"


def rsa_signer(private_key_pem: str) -> Callable[[bytes], bytes]:
    # Loaded only when pushes are on.
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import padding

    key = serialization.load_pem_private_key(private_key_pem.encode(), password=None)
    return lambda data: key.sign(data, padding.PKCS1v15(), hashes.SHA256())


def _segment(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()


class FcmSender:
    """Used from one thread."""

    def __init__(
        self,
        account: ServiceAccount,
        *,
        sign: Callable[[bytes], bytes] | None = None,
        transport: httpx.BaseTransport | None = None,
        clock: Callable[[], float] = time.time,
    ) -> None:
        self._account = account
        self._sign = sign or rsa_signer(account.private_key)
        self._client = httpx.Client(timeout=_TIMEOUT_SECONDS, transport=transport)
        self._clock = clock
        self._access_token = ""
        self._valid_until = 0.0

    def close(self) -> None:
        self._client.close()

    def _signed_statement(self, now: int) -> str:
        parts = [
            {"alg": "RS256", "typ": "JWT"},
            {
                "iss": self._account.client_email,
                "scope": _SCOPE,
                "aud": _TOKEN_URL,
                "iat": now,
                "exp": now + 3600,
            },
        ]
        text = ".".join(_segment(json.dumps(part).encode()) for part in parts)
        return f"{text}.{_segment(self._sign(text.encode()))}"

    def _token(self) -> str:
        now = self._clock()
        if now >= self._valid_until:
            response = self._client.post(
                _TOKEN_URL,
                data={
                    "grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
                    "assertion": self._signed_statement(int(now)),
                },
            )
            response.raise_for_status()
            body = response.json()
            self._access_token = body["access_token"]
            self._valid_until = now + int(body["expires_in"]) - _RENEW_BEFORE_SECONDS
        return self._access_token

    def send(self, *, token: str, title: str, body: str, data: dict[str, str]) -> PushResult:
        try:
            response = self._client.post(
                f"https://fcm.googleapis.com/v1/projects/{self._account.project_id}/messages:send",
                headers={"Authorization": f"Bearer {self._token()}"},
                json={
                    "message": {
                        "token": token,
                        "notification": {"title": title, "body": body},
                        "data": data,
                        "android": {"priority": "HIGH"},
                    }
                },
            )
        except httpx.HTTPStatusError as error:
            logger.warning("Firebase sign-in refused (HTTP %s)", error.response.status_code)
            return PushResult.FAILED
        except (httpx.HTTPError, ValueError, KeyError, TypeError) as error:
            logger.warning("Push request failed: %s", type(error).__name__)
            return PushResult.FAILED
        if response.status_code == 200:
            return PushResult.SENT
        if response.status_code == 401:
            self._valid_until = 0.0  # Sign in again for the next one.
        if response.status_code == 404 and "UNREGISTERED" in response.text:
            return PushResult.TOKEN_GONE
        logger.warning("Firebase refused a push (HTTP %s)", response.status_code)
        return PushResult.FAILED
