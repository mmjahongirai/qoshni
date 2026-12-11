"""Interactive API docs are served outside production only."""

import pytest
from fastapi.testclient import TestClient

import app.main as app_main
from app.core.config import get_settings

_DOC_PATHS = ("/docs", "/redoc", "/openapi.json")


def _client_for(monkeypatch: pytest.MonkeyPatch, environment: str) -> TestClient:
    settings = get_settings().model_copy(update={"environment": environment})
    monkeypatch.setattr(app_main, "get_settings", lambda: settings)
    return TestClient(app_main.create_app())


@pytest.mark.parametrize("path", _DOC_PATHS)
def test_docs_are_hidden_in_production(monkeypatch: pytest.MonkeyPatch, path: str) -> None:
    client = _client_for(monkeypatch, "production")

    assert client.get(path).status_code == 404


@pytest.mark.parametrize("path", _DOC_PATHS)
def test_docs_are_served_in_development(monkeypatch: pytest.MonkeyPatch, path: str) -> None:
    client = _client_for(monkeypatch, "development")

    assert client.get(path).status_code == 200


def test_health_still_served_in_production(monkeypatch: pytest.MonkeyPatch) -> None:
    client = _client_for(monkeypatch, "production")

    assert client.get("/api/v1/health").status_code == 200
