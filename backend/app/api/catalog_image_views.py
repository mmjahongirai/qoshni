"""Photo addresses shared by the owner's and the buyer's catalog."""

from __future__ import annotations

from app.api.schemas.consumer_catalog import CatalogImageView
from app.db.models.consumer_catalog import CatalogItemMedia, ConsumerCatalogItem
from app.domain.consumer_catalog import PRODUCT_IMAGE_MEDIUM, PRODUCT_IMAGE_THUMBNAIL


def catalog_image_views(item: ConsumerCatalogItem) -> list[CatalogImageView]:
    return [image_view(image) for image in item.images]


def image_view(image: CatalogItemMedia) -> CatalogImageView:
    return CatalogImageView(
        media_id=image.id,
        thumbnail_path=f"/api/v1/catalog/media/{image.id}/{PRODUCT_IMAGE_THUMBNAIL}",
        medium_path=f"/api/v1/catalog/media/{image.id}/{PRODUCT_IMAGE_MEDIUM}",
    )
