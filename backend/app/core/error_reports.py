"""Sends crashes to Sentry: where the code broke, never whose data it was handling.

Only what ``_without_personal_data`` lists leaves the server. Error texts are left out,
since a database or validation error can quote a phone number; the server log has them,
under the same ``request_id``.
"""

from __future__ import annotations

import logging
from typing import Any

import sentry_sdk

from app.core.config import Settings
from app.core.rate_limit import FixedWindowCounter, Limit

logger = logging.getLogger(__name__)

# A crash that repeats must not use up the monthly allowance.
_PER_HOUR = Limit("error-report", 30, 3600)
_EVENT_FIELDS = (
    "event_id", "timestamp", "level", "platform", "release", "environment", "tags", "sdk", "type",
)
_FRAME_FIELDS = (
    "filename", "function", "module", "lineno", "in_app",
    "pre_context", "context_line", "post_context",
)


def start_error_reports(settings: Settings, transport: Any = None) -> None:
    """Without an address nothing is sent. A wrong address must not stop the server."""
    dsn = settings.sentry_dsn.get_secret_value().strip() if settings.sentry_dsn else ""
    counter = FixedWindowCounter()

    def before_send(event: dict[str, Any], _hint: object) -> dict[str, Any] | None:
        if counter.hit(_PER_HOUR, "all") is not None:
            return None
        return _without_personal_data(event)

    try:
        sentry_sdk.init(
            dsn=dsn or None,
            transport=transport,
            environment=settings.environment,
            release=settings.release[:12] or None,
            before_send=before_send,
            # Nothing is collected on its own: crashes are handed over in report_crash.
            default_integrations=False,
            auto_enabling_integrations=False,
            auto_session_tracking=False,
            send_client_reports=False,
            max_breadcrumbs=0,
            data_collection={"stack_frame_variables": False, "user_info": False, "http_bodies": []},
        )
    except Exception as error:
        logger.error("Error reports are off: %s", type(error).__name__)


def report_crash(error: BaseException, **tags: str) -> None:
    with sentry_sdk.new_scope() as scope:
        scope.set_tags(tags)
        scope.capture_exception(error)


def finish_error_reports() -> None:
    sentry_sdk.flush(timeout=2)


def _without_personal_data(event: dict[str, Any]) -> dict[str, Any]:
    kept = {name: event[name] for name in _EVENT_FIELDS if name in event}
    kept["exception"] = {
        "values": [
            {
                "type": error.get("type"),
                "module": error.get("module"),
                "stacktrace": {
                    "frames": [
                        {name: frame[name] for name in _FRAME_FIELDS if name in frame}
                        for frame in (error.get("stacktrace") or {}).get("frames", [])
                    ]
                },
            }
            for error in (event.get("exception") or {}).get("values", [])
        ]
    }
    return kept
