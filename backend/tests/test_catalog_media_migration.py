"""Upgrade/downgrade the offering photos revision on SQLite."""

from alembic import command
from alembic.config import Config
from sqlalchemy import inspect
from sqlalchemy.engine import Engine

from app.db.base import Base
from tests.test_business_staff_migration import (  # noqa: F401 (fixtures)
    alembic_config,
    engine,
    sqlite_url,
)


def test_table_matches_the_model_and_goes_away(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, "head")
    model = Base.metadata.tables["catalog_item_media"]
    inspector = inspect(engine)
    columns = {column["name"] for column in inspector.get_columns("catalog_item_media")}
    assert columns == set(model.columns.keys())
    assert [u["column_names"] for u in inspector.get_unique_constraints("catalog_item_media")] == [
        ["catalog_item_id", "sort_order"]
    ]
    [key] = inspector.get_foreign_keys("catalog_item_media")
    assert (key["referred_table"], key["options"]) == (
        "consumer_catalog_items",
        {"ondelete": "CASCADE"},
    )
    command.downgrade(alembic_config, "b0a1f0260001")
    assert "catalog_item_media" not in inspect(engine).get_table_names()
