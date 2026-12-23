"""Private object storage dependency."""

from __future__ import annotations

from fastapi import Depends, HTTPException

from app.core.config import Settings, get_settings
from app.services.object_storage.errors import StorageConfigurationError
from app.services.object_storage.factory import create_object_storage
from app.services.object_storage.port import StoragePort

# Photos are read often and a new S3 client costs time and memory each time.
_shared: tuple[Settings, StoragePort] | None = None


def get_object_storage(settings: Settings = Depends(get_settings)) -> StoragePort:
    try:
        return create_object_storage(settings)
    except StorageConfigurationError as error:
        raise HTTPException(status_code=503, detail="Object storage is unavailable.") from error


def get_product_image_storage(settings: Settings = Depends(get_settings)) -> StoragePort:
    global _shared
    if _shared is None or _shared[0] is not settings:
        try:
            _shared = (settings, create_object_storage(settings))
        except StorageConfigurationError as error:
            raise HTTPException(
                status_code=503,
                detail={
                    "code": "image_storage_unavailable",
                    "message": "Photo storage is not set up.",
                },
            ) from error
    return _shared[1]
