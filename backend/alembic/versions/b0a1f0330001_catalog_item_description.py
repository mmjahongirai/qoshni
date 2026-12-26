"""Item description.

Revision ID: b0a1f0330001
Revises: b0a1f0320001
Create Date: 2026-12-26 14:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0330001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0320001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    if op.get_context().dialect.name == "postgresql":
        # Fail instead of queueing behind a long transaction and blocking the catalog.
        op.execute("SET LOCAL lock_timeout = '10s'")
    # The default also covers items the running server adds before it is updated.
    op.add_column(
        "consumer_catalog_items",
        sa.Column("description", sa.String(length=2000), server_default="", nullable=False),
    )


def downgrade() -> None:
    op.drop_column("consumer_catalog_items", "description")
