"""Photos of catalog offerings.

Revision ID: b0a1f0270001
Revises: b0a1f0260001
Create Date: 2026-12-23 12:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0270001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0260001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "catalog_item_media",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("catalog_item_id", sa.Uuid(), nullable=False),
        sa.Column("sort_order", sa.Integer(), nullable=False),
        sa.Column(
            "created_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.ForeignKeyConstraint(
            ["catalog_item_id"],
            ["consumer_catalog_items.id"],
            name=op.f("fk_catalog_item_media_catalog_item_id_consumer_catalog_items"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_catalog_item_media")),
        sa.UniqueConstraint(
            "catalog_item_id", "sort_order", name="uq_catalog_item_media_item_order"
        ),
    )
    if postgres:
        op.execute("ALTER TABLE catalog_item_media ENABLE ROW LEVEL SECURITY")


def downgrade() -> None:
    op.drop_table("catalog_item_media")
