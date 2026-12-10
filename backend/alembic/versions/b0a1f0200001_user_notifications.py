"""In-app notifications for order events.

Revision ID: b0a1f0200001
Revises: b0a1f0190002
Create Date: 2026-12-10 14:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0200001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0190002"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_KINDS = (
    "'order_placed', 'order_cancelled', 'order_accepted', 'order_rejected', 'order_expired'"
)


def upgrade() -> None:
    op.create_table(
        "user_notifications",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("recipient_user_id", sa.Uuid(), nullable=False),
        sa.Column("kind", sa.String(length=32), nullable=False),
        sa.Column("dedupe_key", sa.String(length=160), nullable=False),
        sa.Column("order_id", sa.Uuid(), nullable=True),
        sa.Column("business_application_id", sa.Uuid(), nullable=True),
        sa.Column("business_title", sa.String(length=256), nullable=True),
        sa.Column("total_minor", sa.Integer(), nullable=True),
        sa.Column("currency_code", sa.String(length=8), nullable=True),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.Column("read_at", sa.DateTime(timezone=True), nullable=True),
        sa.CheckConstraint(f"kind IN ({_KINDS})", name="user_notification_kind_valid"),
        sa.ForeignKeyConstraint(["recipient_user_id"], ["users.id"], ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("id"),
        sa.UniqueConstraint(
            "recipient_user_id",
            "dedupe_key",
            name="uq_user_notification_recipient_dedupe",
        ),
    )
    op.create_index(
        "ix_user_notifications_recipient_created",
        "user_notifications",
        ["recipient_user_id", "created_at"],
    )


def downgrade() -> None:
    op.drop_index("ix_user_notifications_recipient_created", table_name="user_notifications")
    op.drop_table("user_notifications")
