"""Crashes are reported without the data the request carried."""

from __future__ import annotations

import json
from collections.abc import Iterator

import pytest
import sentry_sdk
from fastapi.testclient import TestClient
from sentry_sdk.transport import Transport

from app.core.config import Settings, get_settings
from app.core.error_reports import report_crash, start_error_reports
from app.main import create_app

_DSN = "https://public@o1.ingest.example.com/1"
_PHONE, _NAME, _TOKEN, _ADDRESS = "998901234567", "Aziza", "secret-token", "Chilonzor 5"


class _Sent(Transport):
    def __init__(self) -> None:
        super().__init__()
        self.events: list[dict] = []

    def capture_envelope(self, envelope) -> None:
        self.events.append(envelope.get_event())


@pytest.fixture(autouse=True)
def _off_afterwards() -> Iterator[None]:
    yield
    get_settings.cache_clear()
    sentry_sdk.init()


def test_crash_report_holds_no_request_data() -> None:
    application = create_app()
    sent = _Sent()
    start_error_reports(Settings(sentry_dsn=_DSN, release="0123456789abcdef"), sent)

    @application.post("/boom/{phone}")
    def boom(phone: str, name: str) -> None:
        raise ValueError(f"no such person: {phone} {name}")

    response = TestClient(application).post(
        f"/boom/{_PHONE}?name={_NAME}",
        headers={"Authorization": f"Bearer {_TOKEN}"},
        json={"address": _ADDRESS},
    )

    (event,) = sent.events
    assert event["tags"] == {
        "request_id": response.headers["x-request-id"], "route": "POST /boom/{phone}",
    }
    assert event["release"] == "0123456789ab"
    (error,) = event["exception"]["values"]
    assert error["type"] == "ValueError"
    assert error["stacktrace"]["frames"][-1]["function"] == "boom"
    text = json.dumps(event, default=str)
    for private in (_PHONE, _NAME, _TOKEN, _ADDRESS):
        assert private not in text


def test_a_repeating_crash_is_reported_a_limited_number_of_times() -> None:
    sent = _Sent()
    start_error_reports(Settings(sentry_dsn=_DSN), sent)
    for _ in range(40):
        report_crash(RuntimeError())
    assert len(sent.events) == 30


@pytest.mark.parametrize("dsn", [None, "", "not an address"])
def test_server_starts_without_a_usable_address(dsn: str | None) -> None:
    start_error_reports(Settings(sentry_dsn=dsn))
    report_crash(RuntimeError())
