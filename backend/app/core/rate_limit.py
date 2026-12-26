"""Request limits against floods and SMS abuse.

Counters live in this process's memory: enough for the single API process, gone after a
restart. The SMS total per hour is counted in the database instead (see otp_service).
"""

from __future__ import annotations

import hashlib
import logging
import time
from collections.abc import Callable
from dataclasses import dataclass

from starlette.responses import JSONResponse
from starlette.types import ASGIApp, Receive, Scope, Send

from app.core.client_ip import client_ip
from app.core.config import Settings

logger = logging.getLogger(__name__)

_WRITES = frozenset({"POST", "PUT", "PATCH", "DELETE"})
_MAX_COUNTERS = 50_000


@dataclass(frozen=True)
class Limit:
    name: str
    count: int
    seconds: int


class FixedWindowCounter:
    def __init__(self, clock: Callable[[], float] = time.monotonic) -> None:
        self._clock = clock
        self._counters: dict[tuple[str, str], tuple[int, float]] = {}

    def hit(self, limit: Limit, key: str) -> int | None:
        """Count one request. Returns the seconds to wait when it is over the limit."""
        now = self._clock()
        slot = (limit.name, key)
        used, ends = self._counters.get(slot, (0, 0.0))
        if ends <= now:
            if slot not in self._counters and len(self._counters) >= _MAX_COUNTERS:
                self._make_room(now)
            used, ends = 0, now + limit.seconds
        if used >= limit.count:
            return max(1, int(ends - now + 0.999))
        self._counters[slot] = (used + 1, ends)
        return None

    def _make_room(self, now: float) -> None:
        self._counters = {slot: value for slot, value in self._counters.items() if value[1] > now}
        while len(self._counters) >= _MAX_COUNTERS:
            self._counters.pop(next(iter(self._counters)))


class RateLimitMiddleware:
    def __init__(
        self,
        app: ASGIApp,
        settings: Settings,
        clock: Callable[[], float] = time.monotonic,
    ) -> None:
        self._app = app
        self._ip_header = settings.client_ip_header
        self._counter = FixedWindowCounter(clock)
        prefix = settings.api_v1_prefix
        # Many phones share one address behind a mobile operator, so the
        # address limits are loose and the account limit is the tight one.
        self._by_path = {
            f"{prefix}/auth/otp/challenges": Limit(
                "otp-request", settings.rate_limit_otp_requests_per_ip, 900
            ),
            f"{prefix}/auth/otp/verify": Limit(
                "otp-verify", settings.rate_limit_otp_verifies_per_ip, 900
            ),
        }
        self._writes_by_ip = Limit("write-ip", settings.rate_limit_writes_per_ip, 60)
        self._writes_by_token = Limit("write-token", settings.rate_limit_writes_per_token, 60)
        # Payme and Click retry from a few addresses and must never be turned away.
        self._exempt_prefix = f"{prefix}/payments/providers/"

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        wait = self._over_limit(scope) if scope["type"] == "http" else None
        if wait is None:
            await self._app(scope, receive, send)
            return
        limit, seconds = wait
        logger.warning("rate limit reached: %s", limit.name)
        response = JSONResponse(
            status_code=429,
            headers={"Retry-After": str(seconds)},
            content={
                "error": {
                    "code": "rate_limited",
                    "message": "Too many requests. Try again later.",
                    "retry_after_seconds": seconds,
                    "attempts_remaining": None,
                }
            },
        )
        await response(scope, receive, send)

    def _over_limit(self, scope: Scope) -> tuple[Limit, int] | None:
        if scope["method"] not in _WRITES:
            return None
        path = scope["path"].rstrip("/")
        if path.startswith(self._exempt_prefix):
            return None
        address = client_ip(scope, self._ip_header)
        checks = [(self._writes_by_ip, address)]
        if path in self._by_path:
            checks.append((self._by_path[path], address))
        token = next((v for n, v in scope["headers"] if n == b"authorization"), None)
        if token:
            checks.append((self._writes_by_token, hashlib.sha256(token).hexdigest()))
        for limit, key in checks:
            seconds = self._counter.hit(limit, key)
            if seconds is not None:
                return limit, seconds
        return None
