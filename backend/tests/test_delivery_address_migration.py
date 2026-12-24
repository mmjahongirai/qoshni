"""Upgrade/downgrade the delivery address revision on SQLite."""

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

_PREVIOUS = "b0a1f0270001"
_TABLES = ("user_saved_places", "business_delivery_settings", "consumer_orders", "user_notifications")


def _columns(engine: Engine, table: str) -> set[str]:
    return {column["name"] for column in inspect(engine).get_columns(table)}


def test_old_orders_learn_their_type_and_survive_both_ways(
    alembic_config: Config, engine: Engine
) -> None:
    command.upgrade(alembic_config, _PREVIOUS)
    before = {table: _columns(engine, table) for table in _TABLES}
    checks = {table: _named_checks(engine, table) for table in _TABLES}
    user, quote = "a" * 32, "c" * 32
    with engine.begin() as connection:
        connection.execute(
            text("INSERT INTO users (id, phone_e164, status) VALUES (:u, '+998900001234', 'active')"),
            {"u": user},
        )
        connection.execute(
            text(
                "INSERT INTO checkout_quotes (id, buyer_user_id, request_fingerprint, "
                "fulfillment_type, currency_code, subtotal_minor, total_minor, pricing_revision, "
                "expires_at) VALUES (:q, :u, 'f', 'delivery', 'UZS', 5, 5, 1, '2027-01-01')"
            ),
            {"q": quote, "u": user},
        )
        for order, quoted in (("b" * 32, quote), ("d" * 32, None)):
            connection.execute(
                text(
                    "INSERT INTO consumer_orders (id, buyer_user_id, checkout_correlation_id, "
                    "checkout_quote_id, idempotency_key, status, payment_status, "
                    "fulfillment_status, currency_code, subtotal_minor, total_minor) VALUES "
                    "(:o, :u, 'c', :q, 'k', 'accepted', 'unpaid', 'not_started', 'UZS', 5, 5)"
                ),
                {"o": order, "u": user, "q": quoted},
            )

    command.upgrade(alembic_config, "head")
    for table in _TABLES:
        assert _columns(engine, table) == set(Base.metadata.tables[table].columns.keys()), table
        assert _named_checks(engine, table) == _orm_checks(table), table
    with engine.begin() as connection:
        rows = connection.execute(
            text("SELECT fulfillment_type, payment_method FROM consumer_orders ORDER BY id")
        ).all()
        assert [tuple(row) for row in rows] == [("delivery", "cash"), ("pickup", "cash")]
        connection.execute(text("UPDATE consumer_orders SET fulfillment_status='out_for_delivery'"))

    command.downgrade(alembic_config, _PREVIOUS)
    for table in _TABLES:
        assert _columns(engine, table) == before[table], table
        assert _named_checks(engine, table) == checks[table], table
    with engine.connect() as connection:
        steps = connection.scalars(text("SELECT fulfillment_status FROM consumer_orders")).all()
    assert steps == ["ready", "ready"]
