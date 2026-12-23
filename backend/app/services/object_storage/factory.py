"""Construct a ``StoragePort`` from application settings."""

from __future__ import annotations

from pathlib import Path

from app.core.config import Settings
from app.services.object_storage.errors import StorageConfigurationError
from app.services.object_storage.local import LocalFilesystemStorage
from app.services.object_storage.port import StoragePort
from app.services.object_storage.s3 import S3ObjectStorage


def create_object_storage(settings: Settings) -> StoragePort:
    """Return a configured storage backend or raise ``StorageConfigurationError``."""

    provider = settings.object_storage_provider
    if provider is None:
        raise StorageConfigurationError("Object storage provider is not configured.")

    if provider == "s3":
        bucket = settings.object_storage_bucket
        if not bucket or not bucket.strip():
            raise StorageConfigurationError("S3 object storage requires QOSHNI_OBJECT_STORAGE_BUCKET.")
        # A blank value on the server is the same as none; pasted ones may carry spaces.
        access_key, secret_key = (
            value.get_secret_value().strip() if value is not None else ""
            for value in (
                settings.object_storage_access_key_id,
                settings.object_storage_secret_access_key,
            )
        )
        if not access_key or not secret_key:
            raise StorageConfigurationError(
                "S3 object storage requires access key credentials.",
            )
        region = settings.object_storage_region
        if not region or not region.strip():
            raise StorageConfigurationError("S3 object storage requires QOSHNI_OBJECT_STORAGE_REGION.")

        try:
            import boto3
            from botocore.config import Config
        except ImportError as error:
            raise StorageConfigurationError("S3 object storage dependencies are unavailable.") from error

        session = boto3.session.Session(
            aws_access_key_id=access_key,
            aws_secret_access_key=secret_key,
            region_name=region.strip(),
        )
        client = session.client(
            "s3",
            endpoint_url=settings.object_storage_endpoint,
            config=Config(
                connect_timeout=10,
                read_timeout=60,
                retries={"max_attempts": 2, "mode": "standard"},
                # Supabase Storage and other S3-compatible services need these.
                s3={"addressing_style": "path"} if settings.object_storage_endpoint else None,
                request_checksum_calculation="when_required",
                response_checksum_validation="when_required",
            ),
        )
        return S3ObjectStorage(client=client, bucket=bucket.strip())

    if provider == "local":
        if settings.environment == "production":
            raise StorageConfigurationError(
                "Local filesystem object storage is not permitted in production.",
            )
        root = settings.object_storage_local_root
        if root is None:
            raise StorageConfigurationError(
                "Local object storage requires QOSHNI_OBJECT_STORAGE_LOCAL_ROOT.",
            )
        return LocalFilesystemStorage(
            root_directory=Path(root),
            bucket=settings.object_storage_bucket,
        )

    raise StorageConfigurationError("Unknown object storage provider.")
