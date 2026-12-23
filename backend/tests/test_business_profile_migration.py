"""Upgrade/downgrade the businesses and branches revision on SQLite."""

from collections.abc import Generator
from pathlib import Path

import pytest
from alembic import command
from alembic.config import Config
from sqlalchemy import create_engine, inspect
from sqlalchemy.engine import Engine

from app.core.config import get_settings
from app.db.base import Base

BACKEND_ROOT = Path(__file__).resolve().parents[1]
_REVISION = "b0a1f0220001"
_PREVIOUS = "b0a1f0210001"
_TABLES = {"businesses", "business_branches", "branch_opening_hours", "branch_hour_exceptions"}


@pytest.fixture
def sqlite_url(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[str, None, None]:
    url = f"sqlite:///{(tmp_path / 'business_profile_migration.db').as_posix()}"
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


def test_upgrade_creates_tables_with_orm_constraint_names(
    alembic_config: Config, engine: Engine
) -> None:
    # The models describe the latest revision, so later changes are included.
    command.upgrade(alembic_config, "head")
    inspector = inspect(engine)

    assert _TABLES <= set(inspector.get_table_names())
    for table in _TABLES:
        migrated = {check["name"] for check in inspector.get_check_constraints(table)}
        expected = {
            constraint.name
            for constraint in Base.metadata.tables[table].constraints
            if constraint.__class__.__name__ == "CheckConstraint"
        }
        assert migrated == expected, table


def test_downgrade_drops_tables(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, _REVISION)
    command.downgrade(alembic_config, _PREVIOUS)

    assert not _TABLES & set(inspect(engine).get_table_names())
