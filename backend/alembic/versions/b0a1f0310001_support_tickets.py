"""Support tickets and the support role.

Revision ID: b0a1f0310001
Revises: b0a1f0300001
Create Date: 2026-12-25 12:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0310001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0300001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_KINDS = (
    "'order_placed', 'order_cancelled', 'review_received', 'order_accepted', 'order_rejected', "
    "'order_expired', 'order_ready', 'order_out_for_delivery', 'order_fulfilled', 'review_replied'"
)
_ROLES = "'business_onboarding_reviewer', 'moderator'"
_ACTIONS = "'review_hidden', 'review_restored', 'report_resolved', 'report_dismissed'"
_REASONS = (
    "'spam', 'abuse', 'false_information', 'prohibited_goods', 'fraud', 'personal_data', 'other'"
)
# table, check, column, values before, values added
_WIDENED = (
    (
        "user_notifications",
        "ck_user_notifications_user_notification_kind_valid",
        "kind",
        _KINDS,
        "'support_answered'",
    ),
    (
        "user_platform_role_assignments",
        "ck_user_platform_role_assignments_role_valid",
        "role",
        _ROLES,
        "'support'",
    ),
    (
        "admin_audit_events",
        "ck_admin_audit_events_admin_audit_action_valid",
        "action",
        _ACTIONS,
        "'ticket_answered', 'user_looked_up'",
    ),
    (
        "admin_audit_events",
        "ck_admin_audit_events_admin_audit_reason_valid",
        "reason_code",
        _REASONS,
        "'support_request'",
    ),
)


def _replace_check(table: str, name: str, rule: str) -> None:
    with op.batch_alter_table(table) as batch:
        batch.drop_constraint(op.f(name), type_="check")
        batch.create_check_constraint(op.f(name), rule)


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "support_tickets",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("user_id", sa.Uuid(), nullable=False),
        sa.Column("order_id", sa.Uuid(), nullable=True),
        sa.Column("category", sa.String(length=16), nullable=False),
        sa.Column("text", sa.String(length=2000), nullable=False),
        sa.Column("status", sa.String(length=16), nullable=False),
        sa.Column("answer_text", sa.String(length=2000), nullable=True),
        sa.Column("answered_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("answered_by_user_id", sa.Uuid(), nullable=True),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.CheckConstraint(
            "category IN ('order', 'payment', 'delivery', 'business', 'account', 'other')",
            name=op.f("ck_support_tickets_support_category_valid"),
        ),
        sa.CheckConstraint(
            "status IN ('open', 'answered')", name=op.f("ck_support_tickets_support_status_valid")
        ),
        sa.CheckConstraint(
            "(status = 'answered') = (answer_text IS NOT NULL AND answered_at IS NOT NULL)",
            name=op.f("ck_support_tickets_support_answer_consistent"),
        ),
        sa.ForeignKeyConstraint(
            ["user_id"],
            ["users.id"],
            name=op.f("fk_support_tickets_user_id_users"),
            ondelete="CASCADE",
        ),
        sa.ForeignKeyConstraint(
            ["order_id"],
            ["consumer_orders.id"],
            name=op.f("fk_support_tickets_order_id_consumer_orders"),
            ondelete="SET NULL",
        ),
        sa.ForeignKeyConstraint(
            ["answered_by_user_id"],
            ["users.id"],
            name=op.f("fk_support_tickets_answered_by_user_id_users"),
            ondelete="SET NULL",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_support_tickets")),
    )
    op.create_index("ix_support_tickets_status_created", "support_tickets", ["status", "created_at"])
    op.create_index("ix_support_tickets_user_created", "support_tickets", ["user_id", "created_at"])
    if postgres:
        op.execute("ALTER TABLE support_tickets ENABLE ROW LEVEL SECURITY")
    for table, name, column, old, added in _WIDENED:
        _replace_check(table, name, f"{column} IN ({old}, {added})")


def downgrade() -> None:
    for table, name, column, old, added in _WIDENED:
        op.execute(f"DELETE FROM {table} WHERE {column} IN ({added})")
        _replace_check(table, name, f"{column} IN ({old})")
    op.drop_table("support_tickets")
