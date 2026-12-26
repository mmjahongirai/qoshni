"""Consumer catalog read contracts."""

from __future__ import annotations

import uuid
from datetime import date

from pydantic import BaseModel

from app.domain.consumer_catalog import ConsumerCatalogOfferingKind


class CatalogCategoryView(BaseModel):
    category_id: uuid.UUID
    slug: str
    name_uz: str
    name_ru: str
    name_en: str


class CatalogTopCategoryView(CatalogCategoryView):
    children: list[CatalogCategoryView]


class CatalogCategoryListResponse(BaseModel):
    categories: list[CatalogTopCategoryView]


class CatalogImageView(BaseModel):
    """Paths are relative to this server and open without signing in."""

    media_id: uuid.UUID
    thumbnail_path: str
    medium_path: str


class ConsumerCatalogItemView(BaseModel):
    catalog_item_stable_id: str
    offering_kind: ConsumerCatalogOfferingKind
    category_id: uuid.UUID | None
    title: str
    description: str
    unit_price_minor: int
    currency_code: str
    pricing_revision: int
    # None means stock is not tracked yet; checkout fails closed for such items.
    available_quantity: int | None
    # The first one is the cover.
    images: list[CatalogImageView]


class ConsumerCatalogResponse(BaseModel):
    business_stable_id: str
    business_title: str
    service_category: str | None
    items: list[ConsumerCatalogItemView]


class ShopView(BaseModel):
    business_stable_id: str
    title: str
    service_category: str | None
    item_count: int
    # A few of the items that match the search words.
    matched_items: list[str]
    cover: CatalogImageView | None
    review_count: int
    average_rating: float | None
    accepts_orders: bool
    # Set only when no branch takes orders now and the next opening is known.
    next_open_time: str | None
    next_open_in_days: int | None
    branch_count: int
    # The nearest branch when a place was given, else the first one.
    city: str | None
    address_text: str | None
    latitude: float | None
    longitude: float | None
    distance_m: int | None


class ShopListResponse(BaseModel):
    businesses: list[ShopView]
    has_more: bool


class BuyerBranchView(BaseModel):
    branch_id: uuid.UUID
    name: str
    city: str
    address_text: str
    landmark: str | None
    # Null when the branch has no hours set; such a branch takes orders.
    is_open_now: bool | None
    accepts_orders: bool
    # Next opening in the branch's own time zone; null when open or not known.
    next_open_day: date | None
    next_open_time: str | None
    next_open_in_days: int | None


class BuyerBranchListResponse(BaseModel):
    # True for a business that has not entered any branch.
    accepts_orders: bool
    branches: list[BuyerBranchView]


class ConsumerCatalogErrorResponse(BaseModel):
    code: str
    message: str
