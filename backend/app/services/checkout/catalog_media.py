"""Photos of an offering: rows in the database, files in object storage."""

from __future__ import annotations

import logging
import uuid

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.core.error_reports import report_crash
from app.db.models.consumer_catalog import CatalogItemMedia, ConsumerCatalogItem
from app.domain.consumer_catalog import PRODUCT_IMAGE_SIZES, PRODUCT_IMAGES_PER_ITEM
from app.services.checkout.consumer_catalog_service import (
    ConsumerCatalogWriteError,
    ConsumerCatalogWriteErrorCode,
    get_catalog_offering,
)
from app.services.checkout.product_image import product_image_variants
from app.services.object_storage.errors import StorageError
from app.services.object_storage.port import StoragePort

logger = logging.getLogger(__name__)

_LIMIT_REACHED = ConsumerCatalogWriteError(
    code=ConsumerCatalogWriteErrorCode.IMAGE_LIMIT_REACHED,
    message=f"An offering can have up to {PRODUCT_IMAGES_PER_ITEM} photos.",
)


def media_storage_key(media_id: uuid.UUID, size: int) -> str:
    return f"catalog-media/{media_id}/{size}.jpg"


def add_catalog_image(
    session: Session,
    storage: StoragePort,
    *,
    owner_user_id: uuid.UUID,
    business_application_id: uuid.UUID,
    catalog_item_id: uuid.UUID,
    data: bytes,
) -> ConsumerCatalogItem | ConsumerCatalogWriteError:
    """Store a photo after the ones already there. Commits."""

    def allowed() -> ConsumerCatalogItem | ConsumerCatalogWriteError:
        item = get_catalog_offering(
            session,
            owner_user_id=owner_user_id,
            business_application_id=business_application_id,
            catalog_item_id=catalog_item_id,
        )
        if isinstance(item, ConsumerCatalogWriteError):
            return item
        # Two uploads at once must not pass the limit together.
        session.refresh(item, with_for_update=True)
        count = session.scalar(
            select(func.count()).where(CatalogItemMedia.catalog_item_id == catalog_item_id)
        )
        return _LIMIT_REACHED if count >= PRODUCT_IMAGES_PER_ITEM else item

    checked = allowed()
    # Resizing and uploading are slow; do not hold a database connection meanwhile.
    session.rollback()
    if isinstance(checked, ConsumerCatalogWriteError):
        return checked

    variants = product_image_variants(data)
    if variants is None:
        return ConsumerCatalogWriteError(
            code=ConsumerCatalogWriteErrorCode.IMAGE_INVALID,
            message="The file is not a JPEG, PNG or WebP photo of a supported size.",
        )
    media_id = uuid.uuid4()
    saved = False
    try:
        for size, content in variants.items():
            storage.put(media_storage_key(media_id, size), content, content_type="image/jpeg")
        item = allowed()
        if isinstance(item, ConsumerCatalogWriteError):
            session.rollback()
            return item
        last = session.scalar(
            select(func.max(CatalogItemMedia.sort_order)).where(
                CatalogItemMedia.catalog_item_id == catalog_item_id
            )
        )
        session.add(
            CatalogItemMedia(
                id=media_id,
                catalog_item_id=catalog_item_id,
                sort_order=0 if last is None else last + 1,
            )
        )
        session.commit()
        saved = True
        return item
    except StorageError as error:
        logger.exception("Storing a product photo failed")
        report_crash(error)
        return ConsumerCatalogWriteError(
            code=ConsumerCatalogWriteErrorCode.IMAGE_STORAGE_UNAVAILABLE,
            message="The photo could not be stored.",
        )
    finally:
        if not saved:
            _delete_files(storage, media_id)


def remove_catalog_image(
    session: Session,
    storage: StoragePort,
    *,
    owner_user_id: uuid.UUID,
    business_application_id: uuid.UUID,
    catalog_item_id: uuid.UUID,
    media_id: uuid.UUID,
) -> ConsumerCatalogItem | ConsumerCatalogWriteError:
    """Commits before the files go, so a listed photo always has its files."""
    item = get_catalog_offering(
        session,
        owner_user_id=owner_user_id,
        business_application_id=business_application_id,
        catalog_item_id=catalog_item_id,
    )
    if isinstance(item, ConsumerCatalogWriteError):
        return item
    media = session.get(CatalogItemMedia, media_id)
    if media is None or media.catalog_item_id != catalog_item_id:
        return ConsumerCatalogWriteError(
            code=ConsumerCatalogWriteErrorCode.IMAGE_NOT_FOUND, message="Photo not found."
        )
    session.delete(media)
    session.commit()
    _delete_files(storage, media_id)
    return item


def _delete_files(storage: StoragePort, media_id: uuid.UUID) -> None:
    """A file left behind is unreachable, so a failure is only logged."""
    for size in PRODUCT_IMAGE_SIZES:
        try:
            storage.delete(media_storage_key(media_id, size))
        except StorageError:
            logger.warning("Product photo file was not deleted: %s", media_id, exc_info=True)
