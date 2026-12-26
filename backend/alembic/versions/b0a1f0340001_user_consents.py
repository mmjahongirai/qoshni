"""Consent to the terms and the privacy policy.

Revision ID: b0a1f0340001
Revises: b0a1f0330001
Create Date: 2026-12-26 16:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0340001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0330001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking sign-in.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "user_consents",
        sa.Column("user_id", sa.Uuid(), nullable=False),
        sa.Column("document", sa.String(length=16), nullable=False),
        sa.Column("version", sa.String(length=10), nullable=False),
        sa.Column("language", sa.String(length=2), nullable=False),
        sa.Column("accepted_at", sa.DateTime(timezone=True), nullable=False),
        sa.CheckConstraint(
            "document IN ('terms', 'privacy')",
            name=op.f("ck_user_consents_consent_document_valid"),
        ),
        sa.CheckConstraint(
            "language IN ('en', 'ru', 'uz')", name=op.f("ck_user_consents_consent_language_valid")
        ),
        sa.ForeignKeyConstraint(
            ["user_id"],
            ["users.id"],
            name=op.f("fk_user_consents_user_id_users"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint(
            "user_id", "document", "version", name=op.f("pk_user_consents")
        ),
    )
    if postgres:
        op.execute("ALTER TABLE user_consents ENABLE ROW LEVEL SECURITY")


def downgrade() -> None:
    op.drop_table("user_consents")
