"""Upgrade/downgrade the staff and order branch revision on SQLite."""

from collections.abc import Generator
from pathlib import Path

import pytest
from alembic import command
from alembic.config import Config
from sqlalchemy import create_engine, inspect, text
from sqlalchemy.engine import Engine

from app.core.config import get_settings
from app.db.base import Base

BACKEND_ROOT = Path(__file__).resolve().parents[1]
_REVISION = "b0a1f0240001"
_PREVIOUS = "b0a1f0230001"
_TABLES = {"business_staff", "business_staff_branches"}


@pytest.fixture
def sqlite_url(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[str, None, None]:
    url = f"sqlite:///{(tmp_path / 'business_staff_migration.db').as_posix()}"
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


def _named_checks(engine: Engine, table: str) -> set[str]:
    return {check["name"] for check in inspect(engine).get_check_constraints(table)}


def _orm_checks(table: str) -> set[str]:
    return {
        constraint.name
        for constraint in Base.metadata.tables[table].constraints
        if constraint.__class__.__name__ == "CheckConstraint"
    }


def test_upgrade_matches_the_models(alembic_config: Config, engine: Engine) -> None:
    # The models describe the latest revision, so later changes are included.
    command.upgrade(alembic_config, "head")
    inspector = inspect(engine)

    assert _TABLES <= set(inspector.get_table_names())
    for table in _TABLES | {"consumer_orders"}:
        assert _named_checks(engine, table) == _orm_checks(table), table
        columns = {column["name"] for column in inspector.get_columns(table)}
        assert columns == set(Base.metadata.tables[table].columns.keys()), table
        indexes = {index["name"] for index in inspector.get_indexes(table)}
        assert indexes == {index.name for index in Base.metadata.tables[table].indexes}, table


def test_existing_orders_survive_both_directions(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, _PREVIOUS)
    with engine.begin() as connection:
        connection.execute(
            text("INSERT INTO users (id, phone_e164, status) VALUES (:u, '+998900001234', 'active')"),
            {"u": "a" * 32},
        )
        connection.execute(
            text(
                "INSERT INTO consumer_orders (id, buyer_user_id, checkout_correlation_id, "
                "idempotency_key, status, payment_status, fulfillment_status, currency_code, "
                "subtotal_minor, total_minor) VALUES (:o, :u, 'c', 'k', 'accepted', 'unpaid', "
                "'not_started', 'UZS', 5, 5)"
            ),
            {"o": "b" * 32, "u": "a" * 32},
        )

    command.upgrade(alembic_config, _REVISION)
    with engine.connect() as connection:
        row = connection.execute(text("SELECT total_minor, branch_id FROM consumer_orders")).one()
    assert tuple(row) == (5, None)

    command.downgrade(alembic_config, _PREVIOUS)
    assert not _TABLES & set(inspect(engine).get_table_names())
    with engine.connect() as connection:
        assert connection.scalar(text("SELECT total_minor FROM consumer_orders")) == 5
