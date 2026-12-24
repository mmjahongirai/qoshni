"""Upgrade/downgrade the Payme and Click payments revision on SQLite."""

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

_TABLE = "provider_payments"


def test_table_matches_the_model_and_orders_survive_both_ways(
    alembic_config: Config, engine: Engine
) -> None:
    command.upgrade(alembic_config, "head")
    model = Base.metadata.tables[_TABLE]
    inspector = inspect(engine)
    assert {c["name"] for c in inspector.get_columns(_TABLE)} == set(model.columns.keys())
    assert {i["name"]: bool(i["unique"]) for i in inspector.get_indexes(_TABLE)} == {
        index.name: bool(index.unique) for index in model.indexes
    }
    [key] = inspector.get_foreign_keys(_TABLE)
    assert (key["referred_table"], key["options"]) == ("consumer_orders", {"ondelete": "RESTRICT"})
    for table in (_TABLE, "consumer_orders"):
        assert _named_checks(engine, table) == _orm_checks(table), table
    user = "a" * 32
    with engine.begin() as connection:
        connection.execute(
            text("INSERT INTO users (id, phone_e164, status) VALUES (:u, '+998900001234', 'active')"),
            {"u": user},
        )
        for order, method, paid in (("b" * 32, "payme", "refunded"), ("d" * 32, "click", "paid")):
            connection.execute(
                text(
                    "INSERT INTO consumer_orders (id, buyer_user_id, checkout_correlation_id, "
                    "idempotency_key, status, payment_status, payment_method, "
                    "fulfillment_status, currency_code, subtotal_minor, total_minor) VALUES "
                    "(:o, :u, 'c', 'k', 'accepted', :p, :m, 'not_started', 'UZS', 5, 5)"
                ),
                {"o": order, "u": user, "m": method, "p": paid},
            )

    command.downgrade(alembic_config, "b0a1f0280001")
    assert _TABLE not in inspect(engine).get_table_names()
    with engine.connect() as connection:
        rows = connection.execute(
            text("SELECT payment_method, payment_status FROM consumer_orders ORDER BY id")
        ).all()
    assert [tuple(row) for row in rows] == [("cash", "unpaid"), ("cash", "paid")]
