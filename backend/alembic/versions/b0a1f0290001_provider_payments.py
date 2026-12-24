"""Payme and Click payments for orders.

Revision ID: b0a1f0290001
Revises: b0a1f0280001
Create Date: 2026-12-24 12:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0290001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0280001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_TABLE = "provider_payments"
_METHOD_CHECK = "ck_consumer_orders_consumer_order_payment_method_valid"


def _allow_methods(methods: str) -> None:
    with op.batch_alter_table("consumer_orders") as batch:
        batch.drop_constraint(op.f(_METHOD_CHECK), type_="check")
        batch.create_check_constraint(op.f(_METHOD_CHECK), f"payment_method IN ({methods})")


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    live = sa.text("state IN ('created', 'performed')")
    op.create_table(
        _TABLE,
        sa.Column(
            "id",
            sa.BigInteger().with_variant(sa.Integer(), "sqlite"),
            autoincrement=True,
            nullable=False,
        ),
        sa.Column("provider", sa.String(length=16), nullable=False),
        sa.Column("external_id", sa.String(length=64), nullable=False),
        sa.Column("merchant_ref", sa.String(length=64), nullable=False),
        sa.Column("order_id", sa.Uuid(), nullable=False),
        sa.Column("amount_minor", sa.BigInteger(), nullable=False),
        sa.Column("state", sa.String(length=16), nullable=False),
        sa.Column("cancel_reason", sa.Integer(), nullable=True),
        sa.Column("provider_time_ms", sa.BigInteger(), nullable=False),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.Column("performed_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("cancelled_at", sa.DateTime(timezone=True), nullable=True),
        sa.CheckConstraint(
            "provider IN ('payme', 'click')",
            name=op.f("ck_provider_payments_provider_payment_provider_valid"),
        ),
        sa.CheckConstraint(
            "state IN ('created', 'performed', 'cancelled', 'refunded')",
            name=op.f("ck_provider_payments_provider_payment_state_valid"),
        ),
        sa.CheckConstraint(
            "amount_minor > 0", name=op.f("ck_provider_payments_provider_payment_amount_positive")
        ),
        sa.ForeignKeyConstraint(
            ["order_id"],
            ["consumer_orders.id"],
            name=op.f("fk_provider_payments_order_id_consumer_orders"),
            ondelete="RESTRICT",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_provider_payments")),
        sa.UniqueConstraint("provider", "external_id", name="uq_provider_payments_external_id"),
    )
    op.create_index(
        "uq_provider_payments_one_live_per_order",
        _TABLE,
        ["order_id"],
        unique=True,
        sqlite_where=live,
        postgresql_where=live,
    )
    op.create_index("ix_provider_payments_order_id", _TABLE, ["order_id"])
    op.create_index(
        "ix_provider_payments_statement", _TABLE, ["provider", "merchant_ref", "provider_time_ms"]
    )
    if postgres:
        op.execute("ALTER TABLE provider_payments ENABLE ROW LEVEL SECURITY")
    _allow_methods("'cash', 'payme', 'click'")


def downgrade() -> None:
    # The older version knows neither these methods nor a refund.
    op.execute("UPDATE consumer_orders SET payment_method = 'cash' WHERE payment_method != 'cash'")
    op.execute(
        "UPDATE consumer_orders SET payment_status = 'unpaid' WHERE payment_status = 'refunded'"
    )
    _allow_methods("'cash'")
    op.drop_table(_TABLE)
