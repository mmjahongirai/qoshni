"""One log line for every failed or slow request, and a safe answer for crashes.

Lines carry the route template, never the real path, query or body: those can hold
phone numbers and names.
"""

from __future__ import annotations

import logging
import time
import uuid

from starlette.datastructures import MutableHeaders
from starlette.responses import JSONResponse
from starlette.types import ASGIApp, Message, Receive, Scope, Send

from app.core.error_reports import report_crash

logger = logging.getLogger(__name__)


class RequestLogMiddleware:
    def __init__(self, app: ASGIApp, slow_ms: int) -> None:
        self._app = app
        self._slow_ms = slow_ms

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] != "http":
            await self._app(scope, receive, send)
            return
        request_id = uuid.uuid4().hex[:12]
        status: int | None = None
        started = time.perf_counter()

        async def send_with_id(message: Message) -> None:
            nonlocal status
            if message["type"] == "http.response.start":
                status = message["status"]
                MutableHeaders(scope=message)["X-Request-ID"] = request_id
            await send(message)

        try:
            await self._app(scope, receive, send_with_id)
        except Exception as error:
            logger.exception("request %s crashed: %s %s", request_id, *_route(scope))
            report_crash(error, request_id=request_id, route=" ".join(_route(scope)))
            if status is not None:
                raise
            response = JSONResponse(
                status_code=500,
                content={
                    "error": {
                        "code": "internal_error",
                        "message": "Something went wrong.",
                        "request_id": request_id,
                    }
                },
            )
            await response(scope, receive, send_with_id)
            return
        elapsed = int((time.perf_counter() - started) * 1000)
        if (status or 0) >= 500 or elapsed >= self._slow_ms:
            logger.warning(
                "request %s: %s %s -> %s in %s ms", request_id, *_route(scope), status, elapsed
            )


def _route(scope: Scope) -> tuple[str, str]:
    route = scope.get("route")
    return scope["method"], getattr(route, "path", "(no route)")
