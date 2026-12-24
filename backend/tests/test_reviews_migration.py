"""Upgrade/downgrade the reviews and reports revision on SQLite."""

from alembic import command
from alembic.config import Config
from sqlalchemy import inspect, text
from sqlalchemy.engine import Engine

from app.db.base import Base
from tests.test_business_staff_migration import (  # noqa: F401 (fixtures)
    _named_checks,
    _orm_checks,
    alembic_config,
    engine,
    sqlite_url,
)

_NEW = ("reviews", "reports", "admin_audit_events")
_CHANGED = ("user_notifications", "user_platform_role_assignments")


def _indexes(engine: Engine, table: str) -> dict[str, tuple[bool, str | None]]:
    return {
        index["name"]: (
            bool(index["unique"]),
            str(index.get("dialect_options", {}).get("sqlite_where", "")) or None,
        )
        for index in inspect(engine).get_indexes(table)
    }


def test_tables_match_the_models_both_ways(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, "b0a1f0290001")
    before = {table: (_named_checks(engine, table), _indexes(engine, table)) for table in _CHANGED}

    command.upgrade(alembic_config, "head")
    for table in _NEW:
        model = Base.metadata.tables[table]
        columns = {column["name"] for column in inspect(engine).get_columns(table)}
        assert columns == set(model.columns.keys()), table
        assert set(_indexes(engine, table)) == {index.name for index in model.indexes}, table
    for table in _NEW + _CHANGED:
        assert _named_checks(engine, table) == _orm_checks(table), table
    # Rebuilding the table must not lose "one active grant per role".
    for table in _CHANGED:
        assert _indexes(engine, table) == before[table][1], table
    with engine.begin() as connection:
        connection.execute(
            text("INSERT INTO users (id, phone_e164, status) VALUES (:u, '+998900001234', 'active')"),
            {"u": "a" * 32},
        )
        for number, kind in (("b", "review_received"), ("c", "order_placed")):
            connection.execute(
                text(
                    "INSERT INTO user_notifications (id, recipient_user_id, kind, dedupe_key) "
                    "VALUES (:i, :u, :k, :k)"
                ),
                {"i": number * 32, "u": "a" * 32, "k": kind},
            )

    command.downgrade(alembic_config, "b0a1f0290001")
    assert not set(_NEW) & set(inspect(engine).get_table_names())
    for table in _CHANGED:
        assert (_named_checks(engine, table), _indexes(engine, table)) == before[table], table
    with engine.connect() as connection:
        assert connection.scalars(text("SELECT kind FROM user_notifications")).all() == [
            "order_placed"
        ]
