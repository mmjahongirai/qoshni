"""Order ready/fulfilled notifications and push device tokens.

Revision ID: b0a1f0210001
Revises: b0a1f0200001
Create Date: 2026-12-20 10:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0210001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0200001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_OLD_KINDS = (
    "'order_placed', 'order_cancelled', 'order_accepted', 'order_rejected', 'order_expired'"
)
_NEW_KINDS = f"{_OLD_KINDS}, 'order_ready', 'order_fulfilled'"


def _replace_kind_check(kinds: str) -> None:
    # The metadata naming convention prefixed the name when the table was created.
    constraint_name = op.f("ck_user_notifications_user_notification_kind_valid")
    with op.batch_alter_table("user_notifications", schema=None) as batch:
        batch.drop_constraint(constraint_name, type_="check")
        batch.create_check_constraint(constraint_name, f"kind IN ({kinds})")


def upgrade() -> None:
    _replace_kind_check(_NEW_KINDS)
    op.create_table(
        "push_device_tokens",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("user_id", sa.Uuid(), nullable=False),
        sa.Column("token", sa.String(length=512), nullable=False),
        sa.Column("platform", sa.String(length=16), nullable=False),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.Column(
            "last_seen_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.CheckConstraint(
            "platform IN ('android', 'ios', 'web')",
            name="push_device_token_platform_valid",
        ),
        sa.ForeignKeyConstraint(["user_id"], ["users.id"], ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("id"),
        sa.UniqueConstraint("token", name="uq_push_device_tokens_token"),
    )
    op.create_index("ix_push_device_tokens_user_id", "push_device_tokens", ["user_id"])


def downgrade() -> None:
    op.drop_index("ix_push_device_tokens_user_id", table_name="push_device_tokens")
    op.drop_table("push_device_tokens")
    op.execute(
        "DELETE FROM user_notifications WHERE kind IN ('order_ready', 'order_fulfilled')"
    )
    _replace_kind_check(_OLD_KINDS)
