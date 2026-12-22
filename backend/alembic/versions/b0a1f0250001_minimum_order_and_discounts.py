"""Minimum order, business discounts, and the discount of each quote and order.

Revision ID: b0a1f0250001
Revises: b0a1f0240001
Create Date: 2026-12-23 00:30:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0250001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0240001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_MIN_ORDER_CHECK = "ck_businesses_business_min_order_bounds"
_DISCOUNTED = {
    "checkout_quotes": "ck_checkout_quotes_checkout_quote_discount_non_negative",
    "consumer_orders": "ck_consumer_orders_consumer_order_discount_non_negative",
}


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "discounts",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("business_id", sa.Uuid(), nullable=False),
        sa.Column("scope", sa.String(length=8), nullable=False),
        sa.Column("catalog_item_id", sa.Uuid(), nullable=True),
        sa.Column("percent_bp", sa.Integer(), nullable=True),
        sa.Column("amount_minor", sa.Integer(), nullable=True),
        sa.Column("starts_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("ends_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("status", sa.String(length=8), nullable=False),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.Column(
            "updated_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.CheckConstraint(
            "scope IN ('all', 'item')", name=op.f("ck_discounts_discount_scope_valid")
        ),
        sa.CheckConstraint(
            "status IN ('active', 'ended')", name=op.f("ck_discounts_discount_status_valid")
        ),
        sa.CheckConstraint(
            "(scope = 'item') = (catalog_item_id IS NOT NULL)",
            name=op.f("ck_discounts_discount_scope_item"),
        ),
        sa.CheckConstraint(
            "(percent_bp IS NULL) != (amount_minor IS NULL)",
            name=op.f("ck_discounts_discount_one_value"),
        ),
        sa.CheckConstraint(
            "percent_bp IS NULL OR (percent_bp >= 1 AND percent_bp <= 9000)",
            name=op.f("ck_discounts_discount_percent_bounds"),
        ),
        sa.CheckConstraint(
            "amount_minor IS NULL OR (amount_minor >= 1 AND amount_minor <= 1000000000)",
            name=op.f("ck_discounts_discount_amount_bounds"),
        ),
        sa.CheckConstraint(
            "ends_at IS NULL OR ends_at > starts_at",
            name=op.f("ck_discounts_discount_dates_ordered"),
        ),
        sa.ForeignKeyConstraint(
            ["business_id"],
            ["businesses.id"],
            name=op.f("fk_discounts_business_id_businesses"),
            ondelete="CASCADE",
        ),
        sa.ForeignKeyConstraint(
            ["catalog_item_id"],
            ["consumer_catalog_items.id"],
            name=op.f("fk_discounts_catalog_item_id_consumer_catalog_items"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_discounts")),
    )
    op.create_index(op.f("ix_discounts_business_id"), "discounts", ["business_id"])
    op.create_index(op.f("ix_discounts_catalog_item_id"), "discounts", ["catalog_item_id"])
    with op.batch_alter_table("businesses") as batch_op:
        batch_op.add_column(sa.Column("min_order_minor", sa.Integer(), nullable=True))
        batch_op.create_check_constraint(
            op.f(_MIN_ORDER_CHECK),
            "min_order_minor IS NULL OR (min_order_minor >= 1 AND min_order_minor <= 1000000000)",
        )
    for table, check in _DISCOUNTED.items():
        with op.batch_alter_table(table) as batch_op:
            batch_op.add_column(
                sa.Column("discount_minor", sa.Integer(), server_default="0", nullable=False)
            )
            batch_op.create_check_constraint(op.f(check), "discount_minor >= 0")
    if postgres:
        op.execute("ALTER TABLE discounts ENABLE ROW LEVEL SECURITY")


def downgrade() -> None:
    for table, check in _DISCOUNTED.items():
        with op.batch_alter_table(table) as batch_op:
            batch_op.drop_constraint(op.f(check), type_="check")
            batch_op.drop_column("discount_minor")
    with op.batch_alter_table("businesses") as batch_op:
        batch_op.drop_constraint(op.f(_MIN_ORDER_CHECK), type_="check")
        batch_op.drop_column("min_order_minor")
    op.drop_index(op.f("ix_discounts_catalog_item_id"), table_name="discounts")
    op.drop_index(op.f("ix_discounts_business_id"), table_name="discounts")
    op.drop_table("discounts")
