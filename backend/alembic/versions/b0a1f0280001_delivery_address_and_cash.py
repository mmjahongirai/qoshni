"""Delivery address, fee by distance, and cash on orders.

Revision ID: b0a1f0280001
Revises: b0a1f0270001
Create Date: 2026-12-23 18:00:00.000000
"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0280001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0270001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_ADDRESS_PARTS = {
    "region": 80,
    "district": 80,
    "mahalla": 80,
    "street": 120,
    "house": 24,
    "entrance": 16,
    "floor": 16,
    "apartment": 16,
    "landmark": 160,
    "contact_phone": 24,
}

_SETTINGS = "ck_business_delivery_settings_"
_OLD_SETTINGS_CHECKS = {
    "delivery_mode_valid": "mode IN ('off', 'flat')",
    "delivery_flat_fee": "(mode = 'flat') = (flat_fee_minor IS NOT NULL)",
    "delivery_free_over_bounds": (
        "free_over_minor IS NULL OR (mode = 'flat' AND free_over_minor >= 1 "
        "AND free_over_minor <= 1000000000)"
    ),
}
_NEW_SETTINGS_CHECKS = {
    "delivery_mode_valid": "mode IN ('off', 'flat', 'distance')",
    "delivery_flat_fee": "(mode = 'off') = (flat_fee_minor IS NULL)",
    "delivery_free_over_bounds": (
        "free_over_minor IS NULL OR (mode != 'off' AND free_over_minor >= 1 "
        "AND free_over_minor <= 1000000000)"
    ),
}
_ADDED_SETTINGS_CHECKS = {
    "delivery_per_km": "(mode = 'distance') = (per_km_minor IS NOT NULL)",
    "delivery_per_km_bounds": (
        "per_km_minor IS NULL OR (per_km_minor >= 1 AND per_km_minor <= 1000000)"
    ),
    "delivery_radius_bounds": (
        "radius_m IS NULL OR (mode != 'off' AND radius_m >= 100 AND radius_m <= 100000)"
    ),
    "delivery_distance_radius": "mode != 'distance' OR radius_m IS NOT NULL",
}

_ORDERS = "ck_consumer_orders_"
_ORDER_CHECKS = {
    "consumer_order_fulfillment_type_valid": (
        "fulfillment_type IN ('pickup', 'delivery', 'service_at_location')"
    ),
    "consumer_order_payment_method_valid": "payment_method IN ('cash')",
}
_COLLECTED_BY_FK = "fk_consumer_orders_cash_collected_by_user_id_users"

_KIND_CHECK = "ck_user_notifications_user_notification_kind_valid"
_OLD_KINDS = (
    "'order_placed', 'order_cancelled', 'order_accepted', 'order_rejected', 'order_expired', "
    "'order_ready', 'order_fulfilled'"
)


def _replace_kind_check(kinds: str) -> None:
    with op.batch_alter_table("user_notifications") as batch:
        batch.drop_constraint(op.f(_KIND_CHECK), type_="check")
        batch.create_check_constraint(op.f(_KIND_CHECK), f"kind IN ({kinds})")


def upgrade() -> None:
    if op.get_context().dialect.name == "postgresql":
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    with op.batch_alter_table("user_saved_places") as batch:
        for name, length in _ADDRESS_PARTS.items():
            batch.add_column(sa.Column(name, sa.String(length=length), nullable=True))
    with op.batch_alter_table("business_delivery_settings") as batch:
        batch.add_column(sa.Column("per_km_minor", sa.Integer(), nullable=True))
        batch.add_column(sa.Column("radius_m", sa.Integer(), nullable=True))
        for name in _OLD_SETTINGS_CHECKS:
            batch.drop_constraint(op.f(_SETTINGS + name), type_="check")
        for name, rule in {**_NEW_SETTINGS_CHECKS, **_ADDED_SETTINGS_CHECKS}.items():
            batch.create_check_constraint(op.f(_SETTINGS + name), rule)
    with op.batch_alter_table("consumer_orders") as batch:
        batch.add_column(
            sa.Column(
                "fulfillment_type", sa.String(length=32), server_default="pickup", nullable=False
            )
        )
        batch.add_column(sa.Column("delivery_address", sa.JSON(), nullable=True))
        batch.add_column(sa.Column("delivery_distance_m", sa.Integer(), nullable=True))
        batch.add_column(
            sa.Column("payment_method", sa.String(length=16), server_default="cash", nullable=False)
        )
        batch.add_column(
            sa.Column("cash_collected_at", sa.DateTime(timezone=True), nullable=True)
        )
        batch.add_column(sa.Column("cash_collected_by_user_id", sa.Uuid(), nullable=True))
        batch.create_foreign_key(
            op.f(_COLLECTED_BY_FK),
            "users",
            ["cash_collected_by_user_id"],
            ["id"],
            ondelete="SET NULL",
        )
    # Until now only the quote knew how the buyer wanted the order.
    op.execute(
        "UPDATE consumer_orders SET fulfillment_type = (SELECT checkout_quotes.fulfillment_type "
        "FROM checkout_quotes WHERE checkout_quotes.id = consumer_orders.checkout_quote_id) "
        "WHERE EXISTS (SELECT 1 FROM checkout_quotes "
        "WHERE checkout_quotes.id = consumer_orders.checkout_quote_id)"
    )
    with op.batch_alter_table("consumer_orders") as batch:
        for name, rule in _ORDER_CHECKS.items():
            batch.create_check_constraint(op.f(_ORDERS + name), rule)
    _replace_kind_check(f"{_OLD_KINDS}, 'order_out_for_delivery'")


def downgrade() -> None:
    op.execute("DELETE FROM user_notifications WHERE kind = 'order_out_for_delivery'")
    _replace_kind_check(_OLD_KINDS)
    op.execute(
        "UPDATE consumer_orders SET fulfillment_status = 'ready' "
        "WHERE fulfillment_status = 'out_for_delivery'"
    )
    with op.batch_alter_table("consumer_orders") as batch:
        for name in _ORDER_CHECKS:
            batch.drop_constraint(op.f(_ORDERS + name), type_="check")
        batch.drop_constraint(op.f(_COLLECTED_BY_FK), type_="foreignkey")
        for column in (
            "cash_collected_by_user_id",
            "cash_collected_at",
            "payment_method",
            "delivery_distance_m",
            "delivery_address",
            "fulfillment_type",
        ):
            batch.drop_column(column)
    # The older version cannot charge by distance, so those shops stop delivering.
    op.execute("DELETE FROM business_delivery_settings WHERE mode = 'distance'")
    with op.batch_alter_table("business_delivery_settings") as batch:
        for name in {**_NEW_SETTINGS_CHECKS, **_ADDED_SETTINGS_CHECKS}:
            batch.drop_constraint(op.f(_SETTINGS + name), type_="check")
        for name, rule in _OLD_SETTINGS_CHECKS.items():
            batch.create_check_constraint(op.f(_SETTINGS + name), rule)
        batch.drop_column("radius_m")
        batch.drop_column("per_km_minor")
    with op.batch_alter_table("user_saved_places") as batch:
        for name in _ADDRESS_PARTS:
            batch.drop_column(name)
