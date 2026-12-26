"""Agreement to the terms and the privacy policy."""

from __future__ import annotations

import pytest
from fastapi.testclient import TestClient
from pydantic import ValidationError
from sqlalchemy import create_engine, inspect, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.core.config import Settings, get_settings
from app.db.base import Base
from app.db.models.legal import UserConsent
from tests.test_account_deletion import (  # noqa: F401 (fixtures)
    _BUYER,
    _OWNER,
    _sign_in,
    client,
    engine,
)
from tests.test_business_staff_migration import alembic_config, sqlite_url  # noqa: F401

_URL = "/api/v1/me/consents"
_FIRST = {"version": "2027-01-15", "language": "uz"}


@pytest.fixture
def ask(client: TestClient, monkeypatch: pytest.MonkeyPatch):  # noqa: F811
    def _ask(version: str) -> None:
        monkeypatch.setenv("QOSHNI_LEGAL_VERSION", version)
        get_settings.cache_clear()

    return _ask


def test_nobody_is_asked_before_the_texts_are_approved(client: TestClient) -> None:  # noqa: F811
    assert client.get(_URL).status_code == 401
    assert client.post(_URL, json=_FIRST).status_code == 401
    buyer = _sign_in(client, _BUYER)
    assert client.get(_URL, headers=buyer).json() == {"required_version": None, "accepted": False}
    assert client.post(_URL, headers=buyer, json=_FIRST).status_code == 409


def test_consent_is_kept_per_person_and_version(
    client: TestClient, engine: Engine, ask  # noqa: F811
) -> None:
    ask("2027-01-15")
    buyer, other = _sign_in(client, _BUYER), _sign_in(client, _OWNER)

    def status(who: dict) -> dict:
        return client.get(_URL, headers=who).json()

    assert status(buyer) == {"required_version": "2027-01-15", "accepted": False}
    for body in (_FIRST, {**_FIRST, "language": "ru"}):  # The second changes nothing.
        saved = client.post(_URL, headers=buyer, json=body)
        assert (saved.status_code, saved.json()["accepted"]) == (200, True)
    assert status(buyer)["accepted"] is True
    assert status(other)["accepted"] is False
    with Session(engine) as session:
        rows = session.scalars(select(UserConsent)).all()
        assert {(r.document, r.version, r.language) for r in rows} == {
            ("terms", "2027-01-15", "uz"),
            ("privacy", "2027-01-15", "uz"),
        }

    # New texts ask again, and an old app cannot agree to what it does not show.
    ask("2027-06-01")
    assert status(buyer) == {"required_version": "2027-06-01", "accepted": False}
    refused = client.post(_URL, headers=buyer, json=_FIRST)
    assert (refused.status_code, refused.json()["code"]) == (409, "legal_version_changed")


def test_a_deleted_account_takes_its_consent_along(
    client: TestClient, engine: Engine, ask  # noqa: F811
) -> None:
    ask("2027-01-15")
    buyer = _sign_in(client, _BUYER)
    assert client.post(_URL, headers=buyer, json=_FIRST).status_code == 200
    assert client.delete("/api/v1/me", headers=buyer).status_code == 204
    with Session(engine) as session:
        assert session.scalars(select(UserConsent)).all() == []


@pytest.mark.parametrize("version", ["1", "2027-1-5", "2027-01-15 "])
def test_the_version_is_a_date(version: str) -> None:
    with pytest.raises(ValidationError):
        Settings(legal_version=version)


def test_migration_matches_the_model_both_ways(alembic_config, sqlite_url: str) -> None:  # noqa: F811
    from alembic import command

    engine = create_engine(sqlite_url)  # noqa: F811
    command.upgrade(alembic_config, "head")
    columns = {c["name"]: c["nullable"] for c in inspect(engine).get_columns("user_consents")}
    model = Base.metadata.tables["user_consents"].columns
    assert columns == {c.name: c.nullable for c in model}
    command.downgrade(alembic_config, "b0a1f0330001")
    assert not inspect(engine).has_table("user_consents")
    engine.dispose()
