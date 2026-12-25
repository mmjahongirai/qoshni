"""Staff endpoints need a code from an authenticator app."""

from __future__ import annotations

import base64
import time

import pytest
from alembic import command
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, inspect, select, update
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.base import Base
from app.db.models.identity import AuthSession, User
from app.db.models.platform_roles import UserPlatformRoleAssignment
from app.db.models.staff_second_factor import StaffSecondFactor
from app.services.auth.time_utils import utc_now
from app.services.platform_admin.second_factor import _VALID_FOR, code_at
from tests.test_support import (  # noqa: F401 (fixtures)
    _BUYER,
    _WORKER,
    _sign_in,
    alembic_config,
    client,
    engine,
    sqlite_url,
    staff,
)

_BASE = "/api/v1/me/second-factor"
_QUEUE = "/api/v1/internal/support/tickets"
_KYC = "/api/v1/internal/business/onboarding/applications"


@pytest.fixture(autouse=True)
def _enforced(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setattr(Settings, "staff_second_factor_required", property(lambda _: True))


def _code(key: str, shift: int = 0) -> str:
    return code_at(base64.b32decode(key), int(time.time()) // 30 + shift)


def _verify(client: TestClient, who: dict, code: str):
    return client.post(f"{_BASE}/verify", headers=who, json={"code": code})


def _connect(client: TestClient, who: dict) -> str:
    key = client.post(f"{_BASE}/setup", headers=who).json()["key"]
    assert _verify(client, who, _code(key)).status_code == 204
    return key


def test_codes_match_the_published_examples() -> None:
    # RFC 6238 appendix B, SHA-1, last six digits.
    secret = b"12345678901234567890"
    for seconds, code in ((59, "287082"), (1111111109, "081804"), (20000000000, "353130")):
        assert code_at(secret, seconds // 30) == code


def test_staff_doors_open_only_after_the_code(client: TestClient, staff) -> None:
    refused = client.get(_QUEUE, headers=staff)
    assert (refused.status_code, refused.json()["error"]["code"]) == (403, "second_factor_required")
    assert client.get(_BASE, headers=staff).json() == {
        "required": True,
        "connected": False,
        "verified": False,
    }
    assert _verify(client, staff, "123456").status_code == 409

    first = client.post(f"{_BASE}/setup", headers=staff)
    assert first.headers["cache-control"] == "no-store"
    old_key = first.json()["key"]
    key = client.post(f"{_BASE}/setup", headers=staff).json()["key"]
    assert key != old_key
    assert client.get(_QUEUE, headers=staff).status_code == 403
    code = _code(key)
    assert _verify(client, staff, code).status_code == 204
    assert client.get(_QUEUE, headers=staff).status_code == 200

    # Connected once: nobody can swap the app, and a seen code is spent.
    assert client.post(f"{_BASE}/setup", headers=staff).status_code == 409
    assert _verify(client, staff, code).status_code == 400


def test_each_sign_in_confirms_for_itself_and_it_wears_off(
    client: TestClient, engine: Engine, staff
) -> None:
    key = _connect(client, staff)
    other = _sign_in(client, _WORKER)
    assert client.get(_QUEUE, headers=other).status_code == 403
    assert client.get(_BASE, headers=other).json()["connected"] is True
    assert _verify(client, other, _code(key, 1)).status_code == 204
    assert client.get(_QUEUE, headers=other).status_code == 200

    with Session(engine) as session:
        session.execute(update(AuthSession).values(second_factor_at=utc_now() - _VALID_FOR))
        session.commit()
    assert client.get(_QUEUE, headers=staff).status_code == 403


def test_wrong_codes_lock_even_the_right_one(client: TestClient, staff) -> None:
    key = client.post(f"{_BASE}/setup", headers=staff).json()["key"]
    near = {_code(key, shift) for shift in range(-2, 4)}
    wrong = next(c for c in (f"{n:06d}" for n in range(10)) if c not in near)
    assert [_verify(client, staff, wrong).status_code for _ in range(5)] == [400] * 4 + [429]
    assert _verify(client, staff, _code(key)).status_code == 429
    assert _verify(client, staff, "12ab56").status_code == 422


def test_reviewers_need_it_too_and_buyers_have_nothing_to_set_up(
    client: TestClient, engine: Engine
) -> None:
    buyer = _sign_in(client, _BUYER)
    assert client.get(_BASE, headers=buyer).json()["error"]["code"] == "authorization_denied"
    assert client.post(f"{_BASE}/setup", headers=buyer).status_code == 403
    with Session(engine) as session:
        session.add(
            UserPlatformRoleAssignment(
                user_id=session.scalar(select(User.id).where(User.phone_e164 == _BUYER)),
                role="business_onboarding_reviewer",
                granted_at=utc_now(),
                grant_source="operator_control_plane",
            )
        )
        session.commit()
    refused = client.get(_KYC, headers=buyer)
    assert refused.json()["error"]["code"] == "second_factor_required"
    _connect(client, buyer)
    assert client.get(_KYC, headers=buyer).status_code == 200


def test_deleting_the_account_forgets_the_app(client: TestClient, engine: Engine, staff) -> None:
    _connect(client, staff)
    assert client.delete("/api/v1/me", headers=staff).status_code == 204
    with Session(engine) as session:
        assert session.scalars(select(StaffSecondFactor)).all() == []


def test_migration_matches_the_models_both_ways(alembic_config, sqlite_url: str) -> None:
    database = create_engine(sqlite_url)
    command.upgrade(alembic_config, "head")
    for table in ("staff_second_factors", "auth_sessions"):
        columns = {column["name"] for column in inspect(database).get_columns(table)}
        assert columns == set(Base.metadata.tables[table].columns.keys())
    command.downgrade(alembic_config, "b0a1f0310001")
    after = inspect(database)
    assert not after.has_table("staff_second_factors")
    assert "second_factor_at" not in {c["name"] for c in after.get_columns("auth_sessions")}
    database.dispose()
