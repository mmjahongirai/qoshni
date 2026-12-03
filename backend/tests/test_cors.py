"""CORS allow-list configuration and middleware behaviour."""

from __future__ import annotations

import pytest
from fastapi.testclient import TestClient
from pydantic import ValidationError

from app.core.config import Settings, get_settings
from app.main import create_app

_ALLOWED = "https://app.example.com"
_PREVIEW_REGEX = r"^https://qoshni(-[a-z0-9-]+)?-team\.vercel\.app$"


def _client(monkeypatch: pytest.MonkeyPatch, **env: str) -> TestClient:
    for key, value in env.items():
        monkeypatch.setenv(key, value)
    get_settings.cache_clear()
    return TestClient(create_app())


def _preflight(client: TestClient, origin: str, headers: str = "authorization") -> object:
    return client.options(
        "/api/v1/health",
        headers={
            "Origin": origin,
            "Access-Control-Request-Method": "GET",
            "Access-Control-Request-Headers": headers,
        },
    )


def test_cors_disabled_by_default(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client(monkeypatch)

    response = client.get("/api/v1/health", headers={"Origin": _ALLOWED})

    assert response.status_code == 200
    assert "access-control-allow-origin" not in response.headers


def test_allowed_origin_gets_cors_headers(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client(monkeypatch, QOSHNI_CORS_ALLOWED_ORIGINS=f"{_ALLOWED}, http://localhost:5000")

    response = client.get("/api/v1/health", headers={"Origin": _ALLOWED})
    preflight = _preflight(client, _ALLOWED, "authorization,content-type,idempotency-key")

    assert response.headers["access-control-allow-origin"] == _ALLOWED
    assert preflight.status_code == 200
    assert preflight.headers["access-control-allow-origin"] == _ALLOWED
    assert "access-control-allow-credentials" not in preflight.headers


def test_unlisted_origin_is_refused(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client(monkeypatch, QOSHNI_CORS_ALLOWED_ORIGINS=_ALLOWED)

    response = client.get("/api/v1/health", headers={"Origin": "https://evil.example.com"})
    preflight = _preflight(client, "https://evil.example.com")

    assert "access-control-allow-origin" not in response.headers
    assert preflight.status_code == 400


def test_unlisted_request_header_is_refused(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client(monkeypatch, QOSHNI_CORS_ALLOWED_ORIGINS=_ALLOWED)

    assert _preflight(client, _ALLOWED, "x-unknown-header").status_code == 400


def test_origin_regex_matches_previews_only(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client(monkeypatch, QOSHNI_CORS_ALLOWED_ORIGIN_REGEX=_PREVIEW_REGEX)

    for origin in (
        "https://qoshni-team.vercel.app",
        "https://qoshni-abc123-team.vercel.app",
        "https://qoshni-git-main-team.vercel.app",
    ):
        assert _preflight(client, origin).headers.get("access-control-allow-origin") == origin
    for origin in (
        "https://qoshni-team.vercel.app.evil.com",
        "https://other-team.vercel.app",
        "http://qoshni-team.vercel.app",
    ):
        assert _preflight(client, origin).status_code == 400


@pytest.mark.parametrize(
    "value",
    ["*", "https://app.example.com/", "https://app.example.com/path", "app.example.com", "https://*.example.com"],
)
def test_invalid_origin_rejected(monkeypatch: pytest.MonkeyPatch, value: str) -> None:
    monkeypatch.setenv("QOSHNI_CORS_ALLOWED_ORIGINS", value)

    with pytest.raises(ValidationError):
        Settings()


@pytest.mark.parametrize("value", [".*", "^http://x\\.com$", "^https://x\\.com", "^https://(x$"])
def test_invalid_origin_regex_rejected(monkeypatch: pytest.MonkeyPatch, value: str) -> None:
    monkeypatch.setenv("QOSHNI_CORS_ALLOWED_ORIGIN_REGEX", value)

    with pytest.raises(ValidationError):
        Settings()


def test_production_requires_https_origins(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setenv("QOSHNI_ENVIRONMENT", "production")
    monkeypatch.setenv("QOSHNI_MALWARE_SCANNER_PROVIDER", "clamav")
    monkeypatch.setenv("QOSHNI_CORS_ALLOWED_ORIGINS", "http://localhost:5000")

    with pytest.raises(ValidationError):
        Settings()

    monkeypatch.setenv("QOSHNI_CORS_ALLOWED_ORIGINS", _ALLOWED)
    assert Settings().cors_origins == [_ALLOWED]
