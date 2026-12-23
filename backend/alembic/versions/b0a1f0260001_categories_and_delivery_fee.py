"""Platform categories, delivery settings, and the delivery fee of each quote and order.

Revision ID: b0a1f0260001
Revises: b0a1f0250001
Create Date: 2026-12-23 10:00:00.000000
"""

import uuid
from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "b0a1f0260001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0250001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

_FEE_CHECKS = {
    "checkout_quotes": "ck_checkout_quotes_checkout_quote_delivery_fee_non_negative",
    "consumer_orders": "ck_consumer_orders_consumer_order_delivery_fee_non_negative",
}
_ITEM_CATEGORY_FK = "fk_consumer_catalog_items_category_id_catalog_categories"
_ITEM_CATEGORY_INDEX = "ix_consumer_catalog_items_category_id"

# (slug, uz, ru, en), and the same for the categories below it.
_CATEGORIES = [
    (("groceries", "Oziq-ovqat", "Продукты", "Groceries"), [
        ("bread", "Non va pishiriqlar", "Хлеб и выпечка", "Bread and pastry"),
        ("dairy", "Sut mahsulotlari", "Молочные продукты", "Dairy"),
        ("meat", "Go'sht va parranda", "Мясо и птица", "Meat and poultry"),
        ("fruit-vegetables", "Meva va sabzavotlar", "Фрукты и овощи", "Fruit and vegetables"),
        ("drinks", "Ichimliklar", "Напитки", "Drinks"),
        ("sweets", "Shirinliklar", "Сладости", "Sweets"),
        ("pantry", "Don, yog' va ziravorlar", "Крупы, масло и специи", "Grains, oil and spices"),
    ]),
    (("restaurants", "Tayyor taomlar", "Готовая еда", "Ready meals"), [
        ("national-dishes", "Milliy taomlar", "Национальные блюда", "National dishes"),
        ("fast-food", "Fastfud", "Фастфуд", "Fast food"),
        ("soups-salads", "Sho'rva va salatlar", "Супы и салаты", "Soups and salads"),
        ("desserts", "Desertlar", "Десерты", "Desserts"),
        ("tea-coffee", "Choy va qahva", "Чай и кофе", "Tea and coffee"),
    ]),
    (("pharmacy", "Dorixona", "Аптека", "Pharmacy"), [
        ("medicines", "Dori vositalari", "Лекарства", "Medicines"),
        ("vitamins", "Vitaminlar", "Витамины", "Vitamins"),
        ("medical-supplies", "Tibbiy buyumlar", "Медицинские товары", "Medical supplies"),
        ("baby-care", "Bolalar parvarishi", "Уход за детьми", "Baby care"),
    ]),
    (("shops", "Do'kon tovarlari", "Товары", "Shopping"), [
        ("clothing", "Kiyim", "Одежда", "Clothing"),
        ("shoes-accessories", "Poyabzal va aksessuarlar", "Обувь и аксессуары", "Shoes and accessories"),
        ("electronics", "Elektronika", "Электроника", "Electronics"),
        ("home-kitchen", "Uy va oshxona", "Дом и кухня", "Home and kitchen"),
        ("beauty", "Go'zallik va gigiyena", "Красота и гигиена", "Beauty and hygiene"),
        ("toys", "Bolalar tovarlari", "Детские товары", "Children's goods"),
        ("stationery", "Kanselyariya", "Канцтовары", "Stationery"),
        ("building-materials", "Qurilish mollari", "Стройматериалы", "Building materials"),
    ]),
    (("masters", "Usta xizmatlari", "Услуги мастеров", "Repair services"), [
        ("plumbing", "Santexnika", "Сантехника", "Plumbing"),
        ("electrical", "Elektr ishlari", "Электрика", "Electrical work"),
        ("appliance-repair", "Texnika ta'miri", "Ремонт техники", "Appliance repair"),
        ("renovation", "Uy ta'miri", "Ремонт жилья", "Home renovation"),
        ("cleaning", "Tozalash", "Уборка", "Cleaning"),
    ]),
    (("rent", "Ijara", "Аренда", "Rentals"), [
        ("tools", "Asbob-uskunalar", "Инструменты", "Tools"),
        ("vehicles", "Transport", "Транспорт", "Vehicles"),
        ("event-equipment", "Tadbir jihozlari", "Всё для мероприятий", "Event equipment"),
    ]),
]


def _category_id(slug: str) -> uuid.UUID:
    """The same id in every database."""
    return uuid.uuid5(uuid.NAMESPACE_URL, f"qoshni:catalog-category:{slug}")


def _rows() -> list[dict]:
    rows = []

    def add(category: tuple[str, str, str, str], parent: str | None, order: int) -> None:
        slug, name_uz, name_ru, name_en = category
        rows.append(
            {
                "id": _category_id(slug),
                "parent_id": None if parent is None else _category_id(parent),
                "slug": slug,
                "name_uz": name_uz,
                "name_ru": name_ru,
                "name_en": name_en,
                "sort_order": order,
            }
        )

    for index, (top, _) in enumerate(_CATEGORIES):
        add(top, None, index)
    for top, children in _CATEGORIES:
        for index, child in enumerate(children):
            add(child, top[0], index)
    return rows


def upgrade() -> None:
    postgres = op.get_context().dialect.name == "postgresql"
    if postgres:
        # Fail instead of queueing behind a long transaction and blocking orders.
        op.execute("SET LOCAL lock_timeout = '10s'")
    categories = op.create_table(
        "catalog_categories",
        sa.Column("id", sa.Uuid(), nullable=False),
        sa.Column("parent_id", sa.Uuid(), nullable=True),
        sa.Column("slug", sa.String(length=64), nullable=False),
        sa.Column("name_uz", sa.String(length=80), nullable=False),
        sa.Column("name_ru", sa.String(length=80), nullable=False),
        sa.Column("name_en", sa.String(length=80), nullable=False),
        sa.Column("sort_order", sa.Integer(), nullable=False),
        sa.CheckConstraint(
            "parent_id IS NULL OR parent_id != id",
            name=op.f("ck_catalog_categories_catalog_category_not_own_parent"),
        ),
        sa.ForeignKeyConstraint(
            ["parent_id"],
            ["catalog_categories.id"],
            name=op.f("fk_catalog_categories_parent_id_catalog_categories"),
            ondelete="RESTRICT",
        ),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_catalog_categories")),
        sa.UniqueConstraint("slug", name="uq_catalog_categories_slug"),
    )
    op.create_index(op.f("ix_catalog_categories_parent_id"), "catalog_categories", ["parent_id"])
    op.bulk_insert(categories, _rows())
    op.create_table(
        "business_delivery_settings",
        sa.Column("business_id", sa.Uuid(), nullable=False),
        sa.Column("mode", sa.String(length=16), nullable=False),
        sa.Column("flat_fee_minor", sa.Integer(), nullable=True),
        sa.Column("free_over_minor", sa.Integer(), nullable=True),
        sa.Column(
            "updated_at",
            sa.DateTime(timezone=True),
            server_default=sa.text("CURRENT_TIMESTAMP"),
            nullable=False,
        ),
        sa.CheckConstraint(
            "mode IN ('off', 'flat')",
            name=op.f("ck_business_delivery_settings_delivery_mode_valid"),
        ),
        sa.CheckConstraint(
            "(mode = 'flat') = (flat_fee_minor IS NOT NULL)",
            name=op.f("ck_business_delivery_settings_delivery_flat_fee"),
        ),
        sa.CheckConstraint(
            "flat_fee_minor IS NULL OR (flat_fee_minor >= 0 AND flat_fee_minor <= 1000000000)",
            name=op.f("ck_business_delivery_settings_delivery_flat_fee_bounds"),
        ),
        sa.CheckConstraint(
            "free_over_minor IS NULL OR (mode = 'flat' AND free_over_minor >= 1 "
            "AND free_over_minor <= 1000000000)",
            name=op.f("ck_business_delivery_settings_delivery_free_over_bounds"),
        ),
        sa.ForeignKeyConstraint(
            ["business_id"],
            ["businesses.id"],
            name=op.f("fk_business_delivery_settings_business_id_businesses"),
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("business_id", name=op.f("pk_business_delivery_settings")),
    )
    with op.batch_alter_table("consumer_catalog_items") as batch_op:
        batch_op.add_column(sa.Column("category_id", sa.Uuid(), nullable=True))
        batch_op.create_foreign_key(
            op.f(_ITEM_CATEGORY_FK),
            "catalog_categories",
            ["category_id"],
            ["id"],
            ondelete="SET NULL",
        )
        batch_op.create_index(op.f(_ITEM_CATEGORY_INDEX), ["category_id"])
    for table, check in _FEE_CHECKS.items():
        with op.batch_alter_table(table) as batch_op:
            batch_op.add_column(
                sa.Column("delivery_fee_minor", sa.Integer(), server_default="0", nullable=False)
            )
            batch_op.create_check_constraint(op.f(check), "delivery_fee_minor >= 0")
    if postgres:
        op.execute("ALTER TABLE catalog_categories ENABLE ROW LEVEL SECURITY")
        op.execute("ALTER TABLE business_delivery_settings ENABLE ROW LEVEL SECURITY")


def downgrade() -> None:
    for table, check in _FEE_CHECKS.items():
        with op.batch_alter_table(table) as batch_op:
            batch_op.drop_constraint(op.f(check), type_="check")
            batch_op.drop_column("delivery_fee_minor")
    with op.batch_alter_table("consumer_catalog_items") as batch_op:
        batch_op.drop_index(op.f(_ITEM_CATEGORY_INDEX))
        batch_op.drop_constraint(op.f(_ITEM_CATEGORY_FK), type_="foreignkey")
        batch_op.drop_column("category_id")
    op.drop_table("business_delivery_settings")
    op.drop_index(op.f("ix_catalog_categories_parent_id"), table_name="catalog_categories")
    op.drop_table("catalog_categories")
