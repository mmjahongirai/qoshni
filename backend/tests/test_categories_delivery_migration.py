"""Upgrade/downgrade the categories and delivery fee revision on SQLite."""

from alembic import command
from alembic.config import Config
from sqlalchemy import inspect, text
from sqlalchemy.engine import Engine

from app.db.base import Base
from app.domain.business_onboarding import BusinessServiceCategory
from tests.test_business_staff_migration import (  # noqa: F401 (fixtures)
    _named_checks,
    _orm_checks,
    alembic_config,
    engine,
    sqlite_url,
)

_REVISION = "b0a1f0260001"
_PREVIOUS = "b0a1f0250001"


def test_upgrade_matches_the_models(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, "head")
    inspector = inspect(engine)
    for table in (
        "catalog_categories",
        "business_delivery_settings",
        "consumer_catalog_items",
        "checkout_quotes",
        "consumer_orders",
    ):
        model = Base.metadata.tables[table]
        assert _named_checks(engine, table) == _orm_checks(table), table
        columns = {column["name"] for column in inspector.get_columns(table)}
        assert columns == set(model.columns.keys()), table
        indexes = {index["name"] for index in inspector.get_indexes(table)}
        assert indexes == {index.name for index in model.indexes}, table


def test_categories_are_filled_in_on_two_levels(alembic_config: Config, engine: Engine) -> None:
    command.upgrade(alembic_config, _REVISION)
    with engine.connect() as connection:
        rows = connection.execute(
            text("SELECT id, parent_id, slug, name_uz, name_ru, name_en FROM catalog_categories")
        ).all()
    top = {row.id: row.slug for row in rows if row.parent_id is None}
    # A business's own category always has a matching top category.
    assert set(top.values()) == {category.value for category in BusinessServiceCategory}
    children = [row for row in rows if row.parent_id is not None]
    assert {row.parent_id for row in children} == set(top)
    assert all(row.name_uz and row.name_ru and row.name_en for row in rows)


def test_existing_rows_survive_both_ways(alembic_config: Config, engine: Engine) -> None:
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
                "subtotal_minor, discount_minor, total_minor) VALUES (:o, :u, 'c', 'k', "
                "'accepted', 'unpaid', 'not_started', 'UZS', 5, 1, 4)"
            ),
            {"o": "b" * 32, "u": "a" * 32},
        )
    amounts = text("SELECT subtotal_minor, discount_minor, total_minor FROM consumer_orders")
    command.upgrade(alembic_config, _REVISION)
    with engine.connect() as connection:
        assert connection.scalar(text("SELECT delivery_fee_minor FROM consumer_orders")) == 0
        assert tuple(connection.execute(amounts).one()) == (5, 1, 4)

    command.downgrade(alembic_config, _PREVIOUS)
    tables = inspect(engine).get_table_names()
    assert "catalog_categories" not in tables and "business_delivery_settings" not in tables
    with engine.connect() as connection:
        assert tuple(connection.execute(amounts).one()) == (5, 1, 4)
