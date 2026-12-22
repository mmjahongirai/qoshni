"""Business staff, their branch limits, and the branch of each order.

Revision ID: b0a1f0240001
Revises: b0a1f0230001
Create Date: 2026-12-22 23:30:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0240001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0230001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_ORDER_BRANCH_FK = "fk_consumer_orders_branch_id_business_branches"


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "business_staff",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("business_id", sa.Uuid(), nullable=False),
        sa.Column("phone_e164", sa.String(length=16), nullable=False),
        sa.Column("user_id", sa.Uuid(), nullable=True),
        sa.Column("role", sa.String(length=16), nullable=False),
        sa.Column("all_branches", sa.Boolean(), nullable=False),
        sa.Column("status", sa.String(length=16), nullable=False),
        sa.Column("invited_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("joined_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("removed_at", sa.DateTime(timezone=True), nullable=True),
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
            "role IN ('manager', 'operator')",
            name=op.f("ck_business_staff_business_staff_role_valid"),
        ),
        sa.CheckConstraint(
            "status IN ('invited', 'active', 'removed')",
            name=op.f("ck_business_staff_business_staff_status_valid"),
        ),
        sa.CheckConstraint(
            "status != 'active' OR user_id IS NOT NULL",
            name=op.f("ck_business_staff_business_staff_active_has_user"),
        ),
        sa.ForeignKeyConstraint(
            ["business_id"],
            ["businesses.id"],
            name=op.f("fk_business_staff_business_id_businesses"),
            ondelete="CASCADE",
        ),
        sa.ForeignKeyConstraint(
            ["user_id"],
            ["users.id"],
            name=op.f("fk_business_staff_user_id_users"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_business_staff")),
        sa.UniqueConstraint(
            "business_id", "phone_e164", name="uq_business_staff_business_id_phone_e164"
        ),
    )
    op.create_index(op.f("ix_business_staff_phone_e164"), "business_staff", ["phone_e164"])
    op.create_index(op.f("ix_business_staff_user_id"), "business_staff", ["user_id"])
    op.create_table(
        "business_staff_branches",
        sa.Column("staff_id", sa.Uuid(), nullable=False),
        sa.Column("branch_id", sa.Uuid(), nullable=False),
        sa.ForeignKeyConstraint(
            ["staff_id"],
            ["business_staff.id"],
            name=op.f("fk_business_staff_branches_staff_id_business_staff"),
            ondelete="CASCADE",
        ),
        sa.ForeignKeyConstraint(
            ["branch_id"],
            ["business_branches.id"],
            name=op.f("fk_business_staff_branches_branch_id_business_branches"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("staff_id", "branch_id", name=op.f("pk_business_staff_branches")),
    )
    with op.batch_alter_table("consumer_orders") as batch_op:
        batch_op.add_column(sa.Column("branch_id", sa.Uuid(), nullable=True))
        batch_op.create_foreign_key(
            op.f(_ORDER_BRANCH_FK),
            "business_branches",
            ["branch_id"],
            ["id"],
            ondelete="SET NULL",
        )
    op.create_index(op.f("ix_consumer_orders_branch_id"), "consumer_orders", ["branch_id"])
    if postgres:
        op.execute("ALTER TABLE business_staff ENABLE ROW LEVEL SECURITY")
        op.execute("ALTER TABLE business_staff_branches ENABLE ROW LEVEL SECURITY")


def downgrade() -> None:
    op.drop_index(op.f("ix_consumer_orders_branch_id"), table_name="consumer_orders")
    with op.batch_alter_table("consumer_orders") as batch_op:
        batch_op.drop_constraint(op.f(_ORDER_BRANCH_FK), type_="foreignkey")
        batch_op.drop_column("branch_id")
    op.drop_table("business_staff_branches")
    op.drop_index(op.f("ix_business_staff_user_id"), table_name="business_staff")
    op.drop_index(op.f("ix_business_staff_phone_e164"), table_name="business_staff")
    op.drop_table("business_staff")
