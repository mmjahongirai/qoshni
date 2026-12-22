"""Businesses, branches, weekly opening hours and exception days.

Revision ID: b0a1f0220001
Revises: b0a1f0210001
Create Date: 2026-12-21 22:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0220001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0210001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_HOURS_SHAPE = (
    "(is_closed AND opens_at IS NULL AND closes_at IS NULL) OR "
    "(NOT is_closed AND opens_at IS NOT NULL AND closes_at IS NOT NULL AND opens_at != closes_at)"
)


def _timestamps() -> list[sa.Column]:
    return [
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
    ]


def upgrade() -> None:
    op.create_table(
        "businesses",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("application_id", sa.Uuid(), nullable=False),
        sa.Column("display_name", sa.String(length=128), nullable=False),
        sa.Column("category", sa.String(length=32), nullable=True),
        sa.Column("status", sa.String(length=16), nullable=False),
        sa.Column("logo_ref", sa.String(length=512), nullable=True),
        *_timestamps(),
        sa.CheckConstraint(
            "status IN ('active', 'suspended')",
            name=op.f("ck_businesses_business_status_valid"),
        ),
        sa.CheckConstraint(
            "length(trim(display_name)) > 0",
            name=op.f("ck_businesses_business_display_name_not_blank"),
        ),
        sa.ForeignKeyConstraint(
            ["application_id"],
            ["business_onboarding_applications.id"],
            name=op.f("fk_businesses_application_id_business_onboarding_applications"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_businesses")),
        sa.UniqueConstraint("application_id", name="uq_businesses_application_id"),
    )
    op.create_table(
        "business_branches",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("business_id", sa.Uuid(), nullable=False),
        sa.Column("name", sa.String(length=80), nullable=False),
        sa.Column("city", sa.String(length=64), nullable=False),
        sa.Column("address_text", sa.String(length=256), nullable=False),
        sa.Column("landmark", sa.String(length=128), nullable=True),
        sa.Column("latitude", sa.Float(), nullable=True),
        sa.Column("longitude", sa.Float(), nullable=True),
        sa.Column("phone", sa.String(length=16), nullable=True),
        sa.Column("status", sa.String(length=24), nullable=False),
        sa.Column("timezone", sa.String(length=64), nullable=False),
        *_timestamps(),
        sa.CheckConstraint(
            "status IN ('active', 'temporarily_closed', 'inactive')",
            name=op.f("ck_business_branches_business_branch_status_valid"),
        ),
        sa.CheckConstraint(
            "length(trim(name)) > 0",
            name=op.f("ck_business_branches_business_branch_name_not_blank"),
        ),
        sa.CheckConstraint(
            "length(trim(city)) > 0",
            name=op.f("ck_business_branches_business_branch_city_not_blank"),
        ),
        sa.CheckConstraint(
            "length(trim(address_text)) > 0",
            name=op.f("ck_business_branches_business_branch_address_not_blank"),
        ),
        sa.CheckConstraint(
            "(latitude IS NULL) = (longitude IS NULL)",
            name=op.f("ck_business_branches_business_branch_coordinates_paired"),
        ),
        sa.CheckConstraint(
            "latitude IS NULL OR (latitude >= -90.0 AND latitude <= 90.0)",
            name=op.f("ck_business_branches_business_branch_latitude_valid"),
        ),
        sa.CheckConstraint(
            "longitude IS NULL OR (longitude >= -180.0 AND longitude <= 180.0)",
            name=op.f("ck_business_branches_business_branch_longitude_valid"),
        ),
        sa.ForeignKeyConstraint(
            ["business_id"],
            ["businesses.id"],
            name=op.f("fk_business_branches_business_id_businesses"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_business_branches")),
    )
    op.create_index(
        op.f("ix_business_branches_business_id"), "business_branches", ["business_id"]
    )
    op.create_table(
        "branch_opening_hours",
        sa.Column("branch_id", sa.Uuid(), nullable=False),
        sa.Column("weekday", sa.Integer(), nullable=False),
        sa.Column("opens_at", sa.Time(), nullable=True),
        sa.Column("closes_at", sa.Time(), nullable=True),
        sa.Column("is_closed", sa.Boolean(), nullable=False),
        sa.CheckConstraint(
            "weekday >= 1 AND weekday <= 7",
            name=op.f("ck_branch_opening_hours_branch_opening_weekday_valid"),
        ),
        sa.CheckConstraint(
            _HOURS_SHAPE,
            name=op.f("ck_branch_opening_hours_branch_opening_hours_shape"),
        ),
        sa.ForeignKeyConstraint(
            ["branch_id"],
            ["business_branches.id"],
            name=op.f("fk_branch_opening_hours_branch_id_business_branches"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("branch_id", "weekday", name=op.f("pk_branch_opening_hours")),
    )
    op.create_table(
        "branch_hour_exceptions",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("branch_id", sa.Uuid(), nullable=False),
        sa.Column("day", sa.Date(), nullable=False),
        sa.Column("opens_at", sa.Time(), nullable=True),
        sa.Column("closes_at", sa.Time(), nullable=True),
        sa.Column("is_closed", sa.Boolean(), nullable=False),
        sa.Column("note", sa.String(length=140), nullable=True),
        sa.CheckConstraint(
            _HOURS_SHAPE,
            name=op.f("ck_branch_hour_exceptions_branch_hour_exception_shape"),
        ),
        sa.ForeignKeyConstraint(
            ["branch_id"],
            ["business_branches.id"],
            name=op.f("fk_branch_hour_exceptions_branch_id_business_branches"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_branch_hour_exceptions")),
        sa.UniqueConstraint("branch_id", "day", name="uq_branch_hour_exceptions_branch_id_day"),
    )


def downgrade() -> None:
    op.drop_table("branch_hour_exceptions")
    op.drop_table("branch_opening_hours")
    op.drop_index(op.f("ix_business_branches_business_id"), table_name="business_branches")
    op.drop_table("business_branches")
    op.drop_table("businesses")
