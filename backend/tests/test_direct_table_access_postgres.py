"""Outside database roles cannot reach application tables on PostgreSQL.

Skipped unless ``QOSHNI_TEST_POSTGRES_URL`` names a disposable database whose
URL contains ``test``: the ``public`` schema is dropped. CI runs it against a
real server; a skipped run is UNVERIFIED.
"""

from __future__ import annotations

import os
from collections.abc import Generator
from pathlib import Path

import pytest
from alembic import command
from alembic.config import Config
from sqlalchemy import create_engine, text
from sqlalchemy.engine import Engine
from sqlalchemy.exc import ProgrammingError

from app.core.config import get_settings

_URL = os.environ.get("QOSHNI_TEST_POSTGRES_URL")
_BACKEND_ROOT = Path(__file__).resolve().parents[1]
_PREVIOUS = "b0a1f0220001"
_REVISION = "b0a1f0230001"
_OUTSIDE_ROLES = ("anon", "authenticated")

pytestmark = pytest.mark.skipif(
    not _URL or "test" not in _URL.lower(),
    reason=(
        "QOSHNI_TEST_POSTGRES_URL is unset or is not a disposable test database. "
        "Direct table access was not checked."
    ),
)


@pytest.fixture
def engine(monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    """An empty schema with the roles and default grants Supabase sets up."""
    assert _URL is not None
    monkeypatch.delenv("DATABASE_URL", raising=False)
    monkeypatch.setenv("QOSHNI_DATABASE_URL", _URL)
    get_settings.cache_clear()
    database = create_engine(_URL)
    with database.begin() as connection:
        connection.execute(text("DROP SCHEMA public CASCADE"))
        connection.execute(text("CREATE SCHEMA public"))
        for role in _OUTSIDE_ROLES:
            exists = connection.scalar(
                text("SELECT 1 FROM pg_roles WHERE rolname = :role"), {"role": role}
            )
            if not exists:
                connection.execute(text(f"CREATE ROLE {role} NOLOGIN"))
            connection.execute(text(f"GRANT USAGE ON SCHEMA public TO {role}"))
            for objects in ("TABLES", "SEQUENCES"):
                connection.execute(
                    text(
                        "ALTER DEFAULT PRIVILEGES IN SCHEMA public "
                        f"GRANT ALL ON {objects} TO {role}"
                    )
                )
    yield database
    database.dispose()
    get_settings.cache_clear()


@pytest.fixture
def alembic_config() -> Config:
    config = Config()
    config.set_main_option("script_location", str(_BACKEND_ROOT / "alembic"))
    return config


def _tables(engine: Engine) -> dict[str, bool]:
    """Every public table and whether row-level security is on."""
    with engine.connect() as connection:
        rows = connection.execute(
            text(
                "SELECT c.relname, c.relrowsecurity FROM pg_class c "
                "JOIN pg_namespace n ON n.oid = c.relnamespace "
                "WHERE n.nspname = 'public' AND c.relkind IN ('r', 'p')"
            )
        ).all()
    return {name: enabled for name, enabled in rows}


def _outside_grants(engine: Engine) -> int:
    with engine.connect() as connection:
        return connection.scalar(
            text(
                "SELECT count(*) FROM information_schema.role_table_grants "
                "WHERE table_schema = 'public' AND grantee IN ('anon', 'authenticated')"
            )
        )


def test_outside_roles_lose_access_and_the_backend_keeps_it(
    engine: Engine, alembic_config: Config
) -> None:
    command.upgrade(alembic_config, _PREVIOUS)
    # The hole this revision closes: anon can read users beforehand.
    assert _outside_grants(engine) > 0
    with engine.begin() as connection:
        connection.execute(text("SET LOCAL ROLE anon"))
        connection.execute(text("SELECT * FROM users"))

    command.upgrade(alembic_config, _REVISION)

    tables = _tables(engine)
    assert {"users", "wallets", "consumer_orders", "alembic_version"} <= set(tables)
    assert [name for name, enabled in tables.items() if not enabled] == []
    assert _outside_grants(engine) == 0
    for role in _OUTSIDE_ROLES:
        for statement in ("SELECT * FROM users", "DELETE FROM wallets"):
            with pytest.raises(ProgrammingError, match="permission denied"):
                with engine.begin() as connection:
                    connection.execute(text(f"SET LOCAL ROLE {role}"))
                    connection.execute(text(statement))

    with engine.begin() as connection:
        connection.execute(
            text(
                "INSERT INTO users (id, phone_e164, status) "
                "VALUES (gen_random_uuid(), '+998900001234', 'active')"
            )
        )
        assert connection.scalar(text("SELECT count(*) FROM users")) == 1


def test_tables_created_later_are_not_granted_to_outside_roles(
    engine: Engine, alembic_config: Config
) -> None:
    command.upgrade(alembic_config, _REVISION)

    with engine.begin() as connection:
        connection.execute(text("CREATE TABLE added_later (id serial PRIMARY KEY)"))

    assert _outside_grants(engine) == 0


def test_downgrade_does_not_reopen_access(engine: Engine, alembic_config: Config) -> None:
    command.upgrade(alembic_config, _REVISION)
    command.downgrade(alembic_config, _PREVIOUS)

    assert not any(_tables(engine).values())
    assert _outside_grants(engine) == 0


def test_every_table_at_head_has_row_level_security(
    engine: Engine, alembic_config: Config
) -> None:
    """A migration that adds a table must also enable row-level security on it."""
    command.upgrade(alembic_config, "head")

    assert [name for name, enabled in _tables(engine).items() if not enabled] == []
