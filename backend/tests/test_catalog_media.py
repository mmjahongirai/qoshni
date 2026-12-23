"""Photos of an offering: upload, public address, removal."""

from __future__ import annotations

import uuid
from io import BytesIO
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from PIL import Image
from sqlalchemy.engine import Engine

from app.core.config import get_settings
from app.domain.consumer_catalog import PRODUCT_IMAGE_MAX_UPLOAD_BYTES
from app.services.checkout import product_image
from app.services.checkout.product_image import product_image_variants
from app.services.demo_catalog.seed import demo_business_stable_id
from app.services.object_storage.errors import StorageOperationError
from app.services.object_storage.local import LocalFilesystemStorage
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BREAD,
    _items_url,
    client,
    engine,
)
from tests.test_trade_rules import _bread, shop  # noqa: F401


@pytest.fixture
def files(engine: Engine, tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Path:  # noqa: F811
    root = tmp_path / "photos"
    monkeypatch.setenv("QOSHNI_OBJECT_STORAGE_PROVIDER", "local")
    monkeypatch.setenv("QOSHNI_OBJECT_STORAGE_LOCAL_ROOT", str(root))
    get_settings.cache_clear()
    return root


def _stored(root: Path) -> list[str]:
    return sorted(path.name for path in root.rglob("*.jpg"))


def _photo(size=(1600, 1200), color="red", format="JPEG", mode="RGB", **save) -> bytes:
    out = BytesIO()
    Image.new(mode, size, color).save(out, format, **save)
    return out.getvalue()


def _open(data: bytes) -> Image.Image:
    return Image.open(BytesIO(data))


def _upload(client: TestClient, who: dict, item: dict, data: bytes):  # noqa: F811
    return client.post(
        f"{_items_url()}/{item['catalog_item_id']}/media",
        headers=who,
        files={"file": ("photo.jpg", data, "image/jpeg")},
    )


def test_photo_is_shown_to_buyers_in_two_sizes(client: TestClient, shop, files: Path) -> None:
    owner, buyer, *_ = shop
    before = _bread(client, owner)
    assert before["images"] == []
    saved = _upload(client, owner, before, _photo())
    assert saved.status_code == 201, saved.text
    assert saved.json()["pricing_revision"] == before["pricing_revision"]
    [image] = saved.json()["images"]
    assert _bread(client, owner)["images"] == [image]
    seen = client.get(
        f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/items",
        headers=buyer,
    ).json()["items"]
    assert {i["catalog_item_stable_id"]: i["images"] for i in seen}[_BREAD] == [image]

    for path, size in ((image["thumbnail_path"], (200, 150)), (image["medium_path"], (800, 600))):
        # Without signing in.
        shown = client.get(path)
        assert (shown.status_code, shown.headers["content-type"]) == (200, "image/jpeg")
        assert "immutable" in shown.headers["cache-control"]
        assert _open(shown.content).size == size
    assert client.get(f"/api/v1/catalog/media/{image['media_id']}/500").status_code == 404
    assert client.get(f"/api/v1/catalog/media/{uuid.uuid4()}/200").status_code == 404


def test_photos_keep_their_order_and_can_be_removed(client: TestClient, shop, files: Path) -> None:
    owner, *_ = shop
    item = _bread(client, owner)
    for _ in range(5):
        saved = _upload(client, owner, item, _photo((50, 50)))
        assert saved.status_code == 201
    ids = [image["media_id"] for image in saved.json()["images"]]
    full = _upload(client, owner, item, _photo())
    assert (full.status_code, full.json()["detail"]["code"]) == (409, "image_limit_reached")
    assert len(_stored(files)) == 10

    url = f"{_items_url()}/{item['catalog_item_id']}/media"
    removed = client.delete(f"{url}/{ids[0]}", headers=owner)
    assert [image["media_id"] for image in removed.json()["images"]] == ids[1:]
    assert client.get(f"/api/v1/catalog/media/{ids[0]}/200").status_code == 404
    assert len(_stored(files)) == 8
    assert client.delete(f"{url}/{ids[0]}", headers=owner).status_code == 404
    added = _upload(client, owner, item, _photo()).json()["images"]
    assert [image["media_id"] for image in added][:4] == ids[1:]


def test_only_the_business_changes_its_photos(client: TestClient, shop, files: Path) -> None:
    owner, buyer, *_ = shop
    item = _bread(client, owner)
    assert _upload(client, {}, item, _photo()).status_code == 401
    assert _upload(client, buyer, item, _photo()).status_code == 404
    assert _stored(files) == []
    media_id = _upload(client, owner, item, _photo()).json()["images"][0]["media_id"]
    url = f"{_items_url()}/{item['catalog_item_id']}/media/{media_id}"
    assert client.delete(url, headers=buyer).status_code == 404
    other = next(
        i
        for i in client.get(_items_url(), headers=owner).json()["items"]
        if i["catalog_item_id"] != item["catalog_item_id"]
    )
    wrong = f"{_items_url()}/{other['catalog_item_id']}/media/{media_id}"
    assert client.delete(wrong, headers=owner).status_code == 404
    assert len(_stored(files)) == 2


def test_unusable_files_are_refused(client: TestClient, shop, files: Path) -> None:
    owner, *_ = shop
    item = _bread(client, owner)
    svg = b"<svg xmlns='http://www.w3.org/2000/svg'><script>alert(1)</script></svg>"
    for data in (b"", b"not a photo", svg, _photo()[:400], _photo(format="GIF")):
        refused = _upload(client, owner, item, data)
        assert (refused.status_code, refused.json()["detail"]["code"]) == (422, "image_invalid")
    large = _upload(client, owner, item, b"0" * (PRODUCT_IMAGE_MAX_UPLOAD_BYTES + 1))
    assert (large.status_code, large.json()["detail"]["code"]) == (422, "image_too_large")
    assert _stored(files) == []


def test_without_storage_the_catalog_still_works(client: TestClient, shop) -> None:
    owner, *_ = shop
    refused = _upload(client, owner, _bread(client, owner), _photo())
    assert (refused.status_code, refused.json()["detail"]["code"]) == (
        503,
        "image_storage_unavailable",
    )


def test_failed_storage_leaves_nothing_behind(
    client: TestClient, shop, files: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    owner, *_ = shop
    put = LocalFilesystemStorage.put

    def failing(self, key: str, data: bytes, **kwargs) -> None:
        if key.endswith("/200.jpg"):
            raise StorageOperationError("full")
        put(self, key, data, **kwargs)

    monkeypatch.setattr(LocalFilesystemStorage, "put", failing)
    refused = _upload(client, owner, _bread(client, owner), _photo())
    assert (refused.status_code, refused.json()["detail"]["code"]) == (
        503,
        "image_storage_unavailable",
    )
    assert _bread(client, owner)["images"] == []
    assert _stored(files) == []


def test_metadata_is_dropped_and_rotation_applied() -> None:
    exif = Image.Exif()
    exif[0x0112] = 6  # Turned a quarter to the right.
    exif[0x010F] = "SecretCamera"
    data = _photo((400, 200), exif=exif, comment=b"SecretComment")
    assert b"SecretCamera" in data and b"SecretComment" in data
    variants = product_image_variants(data)
    assert variants is not None
    assert _open(variants[800]).size == (200, 400)
    for content in variants.values():
        assert b"Secret" not in content
        assert not _open(content).getexif()


def test_transparent_parts_become_white() -> None:
    for format, mode, clear in (("PNG", "RGBA", (0, 0, 0, 0)), ("WEBP", "RGBA", (0, 0, 0, 0))):
        variants = product_image_variants(_photo((40, 40), clear, format, mode))
        assert variants is not None
        assert _open(variants[200]).getpixel((5, 5)) == (255, 255, 255)
    # Small photos are not blown up.
    assert _open(variants[800]).size == (40, 40)


def test_huge_dimensions_are_refused_before_decoding(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setattr(product_image, "_MAX_PIXELS_DEFAULT", 10_000)
    monkeypatch.setattr(product_image, "_MAX_PIXELS", {"JPEG": 40_000})
    assert product_image_variants(_photo((101, 100), format="PNG")) is None
    assert product_image_variants(_photo((200, 200))) is not None
    assert product_image_variants(_photo((201, 200))) is None
