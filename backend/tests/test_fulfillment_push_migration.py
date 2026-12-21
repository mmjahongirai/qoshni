"""Upgrade/downgrade the fulfillment notices and push tokens revision on SQLite."""

import uuid
from collections.abc import Generator
from pathlib import Path

import pytest
from alembic import command
from alembic.config import Config
from sqlalchemy import create_engine, inspect, text
from sqlalchemy.engine import Engine
from sqlalchemy.exc import IntegrityError

from app.core.config import get_settings

BACKEND_ROOT = Path(__file__).resolve().parents[1]
_REVISION = "b0a1f0210001"
_PREVIOUS = "b0a1f0200001"


@pytest.fixture
def sqlite_url(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[str, None, None]:
    url = f"sqlite:///{(tmp_path / 'push_migration.db').as_posix()}"
    monkeypatch.delenv("DATABASE_URL", raising=False)
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    get_settings.cache_clear()
    yield url
    get_settings.cache_clear()


@pytest.fixture
def alembic_config(sqlite_url: str) -> Config:
    config = Config()
    config.set_main_option("script_location", str(BACKEND_ROOT / "alembic"))
    return config


@pytest.fixture
def engine(sqlite_url: str) -> Generator[Engine, None, None]:
    sqlite_engine = create_engine(sqlite_url)
    yield sqlite_engine
    sqlite_engine.dispose()


def _insert_user(engine: Engine) -> str:
    user_id = uuid.uuid4().hex
    with engine.begin() as connection:
        connection.execute(
            text(
                "INSERT INTO users (id, phone_e164, status, created_at, updated_at) "
                "VALUES (:id, '+998900001234', 'active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)"
            ),
            {"id": user_id},
        )
    return user_id


def _insert_notice(engine: Engine, user_id: str, kind: str) -> None:
    with engine.begin() as connection:
        connection.execute(
            text(
                "INSERT INTO user_notifications (id, recipient_user_id, kind, dedupe_key) "
                "VALUES (:id, :user_id, :kind, :key)"
            ),
            {"id": uuid.uuid4().hex, "user_id": user_id, "kind": kind, "key": uuid.uuid4().hex},
        )


def test_upgrade_allows_new_kinds_and_creates_token_table(
    alembic_config: Config, engine: Engine
) -> None:
    command.upgrade(alembic_config, _REVISION)

    assert "push_device_tokens" in inspect(engine).get_table_names()
    user_id = _insert_user(engine)
    _insert_notice(engine, user_id, "order_ready")
    _insert_notice(engine, user_id, "order_fulfilled")
    _insert_notice(engine, user_id, "order_accepted")
    with pytest.raises(IntegrityError):
        _insert_notice(engine, user_id, "not_a_kind")


def test_downgrade_restores_previous_kinds(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, _REVISION)
    user_id = _insert_user(engine)
    _insert_notice(engine, user_id, "order_ready")
    _insert_notice(engine, user_id, "order_accepted")

    command.downgrade(alembic_config, _PREVIOUS)

    assert "push_device_tokens" not in inspect(engine).get_table_names()
    with engine.connect() as connection:
        kinds = connection.execute(text("SELECT kind FROM user_notifications")).scalars().all()
    assert kinds == ["order_accepted"]
    with pytest.raises(IntegrityError):
        _insert_notice(engine, user_id, "order_ready")
