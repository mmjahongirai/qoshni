"""Reviews, reports and the moderators' audit trail.

Revision ID: b0a1f0300001
Revises: b0a1f0290001
Create Date: 2026-12-25 00:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0300001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0290001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_KIND_CHECK = "ck_user_notifications_user_notification_kind_valid"
_OLD_KINDS = (
    "'order_placed', 'order_cancelled', 'order_accepted', 'order_rejected', 'order_expired', "
    "'order_ready', 'order_out_for_delivery', 'order_fulfilled'"
)
_NEW_KINDS = (
    "'order_placed', 'order_cancelled', 'review_received', 'order_accepted', 'order_rejected', "
    "'order_expired', 'order_ready', 'order_out_for_delivery', 'order_fulfilled', 'review_replied'"
)
_ROLES = "user_platform_role_assignments"
_ROLE_CHECK = "ck_user_platform_role_assignments_role_valid"
_REASONS = (
    "'spam', 'abuse', 'false_information', 'prohibited_goods', 'fraud', 'personal_data', 'other'"
)


def _replace_check(table: str, name: str, rule: str) -> None:
    with op.batch_alter_table(table) as batch:
        batch.drop_constraint(op.f(name), type_="check")
        batch.create_check_constraint(op.f(name), rule)


def _created_at() -> sa.Column:
    return sa.Column(
        "created_at",
        sa.DateTime(timezone=True),
        server_default=sa.text("CURRENT_TIMESTAMP"),
        nullable=False,
    )


def _fk(table: str, column: str, target: str, ondelete: str) -> sa.ForeignKeyConstraint:
    return sa.ForeignKeyConstraint(
        [column], [f"{target}.id"], name=op.f(f"fk_{table}_{column}_{target}"), ondelete=ondelete
    )


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    op.create_table(
        "reviews",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("order_id", sa.Uuid(), nullable=False),
        sa.Column("author_user_id", sa.Uuid(), nullable=False),
        sa.Column("business_application_id", sa.Uuid(), nullable=False),
        sa.Column("rating", sa.Integer(), nullable=False),
        sa.Column("text", sa.String(length=1000), nullable=True),
        sa.Column("status", sa.String(length=16), nullable=False),
        sa.Column("reply_text", sa.String(length=1000), nullable=True),
        sa.Column("replied_at", sa.DateTime(timezone=True), nullable=True),
        sa.Column("replied_by_user_id", sa.Uuid(), nullable=True),
        _created_at(),
        sa.CheckConstraint(
            "rating >= 1 AND rating <= 5", name=op.f("ck_reviews_review_rating_bounds")
        ),
        sa.CheckConstraint(
            "status IN ('published', 'hidden')", name=op.f("ck_reviews_review_status_valid")
        ),
        sa.CheckConstraint(
            "(reply_text IS NULL) = (replied_at IS NULL)",
            name=op.f("ck_reviews_review_reply_consistent"),
        ),
        _fk("reviews", "order_id", "consumer_orders", "CASCADE"),
        _fk("reviews", "author_user_id", "users", "CASCADE"),
        _fk("reviews", "business_application_id", "business_onboarding_applications", "CASCADE"),
        _fk("reviews", "replied_by_user_id", "users", "SET NULL"),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_reviews")),
        sa.UniqueConstraint("order_id", name="uq_reviews_order_id"),
    )
    op.create_index(op.f("ix_reviews_author_user_id"), "reviews", ["author_user_id"])
    op.create_index(
        "ix_reviews_business_status_created",
        "reviews",
        ["business_application_id", "status", "created_at"],
    )
    op.create_table(
        "reports",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("reporter_user_id", sa.Uuid(), nullable=False),
        sa.Column("target_kind", sa.String(length=16), nullable=False),
        sa.Column("target_id", sa.Uuid(), nullable=False),
        sa.Column("reason_code", sa.String(length=32), nullable=False),
        sa.Column("text", sa.String(length=1000), nullable=True),
        sa.Column("status", sa.String(length=16), nullable=False),
        _created_at(),
        sa.Column("decided_at", sa.DateTime(timezone=True), nullable=True),
        sa.CheckConstraint(
            "target_kind IN ('review', 'business')", name=op.f("ck_reports_report_target_kind_valid")
        ),
        sa.CheckConstraint(
            f"reason_code IN ({_REASONS})", name=op.f("ck_reports_report_reason_valid")
        ),
        sa.CheckConstraint(
            "status IN ('open', 'resolved', 'dismissed')",
            name=op.f("ck_reports_report_status_valid"),
        ),
        _fk("reports", "reporter_user_id", "users", "CASCADE"),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_reports")),
    )
    is_open = sa.text("status = 'open'")
    op.create_index(
        "uq_reports_one_open_per_reporter",
        "reports",
        ["reporter_user_id", "target_kind", "target_id"],
        unique=True,
        sqlite_where=is_open,
        postgresql_where=is_open,
    )
    op.create_index("ix_reports_status_created", "reports", ["status", "created_at"])
    op.create_index("ix_reports_target", "reports", ["target_kind", "target_id"])
    op.create_table(
        "admin_audit_events",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("actor_user_id", sa.Uuid(), nullable=False),
        sa.Column("action", sa.String(length=32), nullable=False),
        sa.Column("target_kind", sa.String(length=16), nullable=False),
        sa.Column("target_id", sa.Uuid(), nullable=False),
        sa.Column("reason_code", sa.String(length=32), nullable=False),
        sa.Column("note", sa.String(length=1000), nullable=True),
        sa.Column("before", sa.JSON(), nullable=False),
        sa.Column("after", sa.JSON(), nullable=False),
        _created_at(),
        sa.CheckConstraint(
            "action IN ('review_hidden', 'review_restored', 'report_resolved', 'report_dismissed')",
            name=op.f("ck_admin_audit_events_admin_audit_action_valid"),
        ),
        sa.CheckConstraint(
            f"reason_code IN ({_REASONS})",
            name=op.f("ck_admin_audit_events_admin_audit_reason_valid"),
        ),
        _fk("admin_audit_events", "actor_user_id", "users", "RESTRICT"),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_admin_audit_events")),
    )
    op.create_index("ix_admin_audit_events_created", "admin_audit_events", ["created_at"])
    op.create_index(
        "ix_admin_audit_events_target", "admin_audit_events", ["target_kind", "target_id"]
    )
    if postgres:
        for table in ("reviews", "reports", "admin_audit_events"):
            op.execute(f"ALTER TABLE {table} ENABLE ROW LEVEL SECURITY")
    _replace_check("user_notifications", _KIND_CHECK, f"kind IN ({_NEW_KINDS})")
    _replace_check(_ROLES, _ROLE_CHECK, "role IN ('business_onboarding_reviewer', 'moderator')")


def downgrade() -> None:
    op.execute(f"DELETE FROM {_ROLES} WHERE role = 'moderator'")
    _replace_check(_ROLES, _ROLE_CHECK, "role IN ('business_onboarding_reviewer')")
    op.execute("DELETE FROM user_notifications WHERE kind IN ('review_received', 'review_replied')")
    _replace_check("user_notifications", _KIND_CHECK, f"kind IN ({_OLD_KINDS})")
    op.drop_table("admin_audit_events")
    op.drop_table("reports")
    op.drop_table("reviews")
