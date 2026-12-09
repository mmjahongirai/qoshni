"""Consumer catalog read contracts."""

from __future__ import annotations

from pydantic import BaseModel

from app.domain.consumer_catalog import ConsumerCatalogOfferingKind


class ConsumerCatalogItemView(BaseModel):
    catalog_item_stable_id: str
    offering_kind: ConsumerCatalogOfferingKind
    title: str
    unit_price_minor: int
    currency_code: str
    pricing_revision: int
    # None means stock is not tracked yet; checkout fails closed for such items.
    available_quantity: int | None


class ConsumerCatalogResponse(BaseModel):
    business_stable_id: str
    business_title: str
    service_category: str | None
    items: list[ConsumerCatalogItemView]


class ConsumerCatalogErrorResponse(BaseModel):
    code: str
    message: str
