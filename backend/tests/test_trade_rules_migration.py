"""Upgrade/downgrade the minimum order and discount revision on SQLite."""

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

_REVISION = "b0a1f0250001"
_PREVIOUS = "b0a1f0240001"


def test_upgrade_matches_the_models(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, _REVISION)
    inspector = inspect(engine)
    for table in ("discounts", "businesses", "checkout_quotes", "consumer_orders"):
        assert _named_checks(engine, table) == _orm_checks(table), table
        columns = {column["name"] for column in inspector.get_columns(table)}
        assert columns == set(Base.metadata.tables[table].columns.keys()), table
        indexes = {index["name"] for index in inspector.get_indexes(table)}
        assert indexes == {index.name for index in Base.metadata.tables[table].indexes}, table


def test_existing_orders_get_no_discount(alembic_config: Config, engine: Engine) -> None:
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
        row = connection.execute(
            text("SELECT subtotal_minor, discount_minor, total_minor FROM consumer_orders")
        ).one()
    assert tuple(row) == (5, 0, 5)

    command.downgrade(alembic_config, _PREVIOUS)
    assert "discounts" not in inspect(engine).get_table_names()
    with engine.connect() as connection:
        assert connection.scalar(text("SELECT total_minor FROM consumer_orders")) == 5
