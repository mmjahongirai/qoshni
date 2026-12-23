"""Turn an uploaded photo into the two sizes the app shows.

The original file is never stored. Re-encoding leaves only pixels, so location
data and anything else hidden in the upload does not reach other people.
"""

from __future__ import annotations

import struct
import threading
from io import BytesIO

from PIL import Image, ImageOps

from app.domain.consumer_catalog import PRODUCT_IMAGE_SIZES

_FORMATS = ("JPEG", "PNG", "WEBP")
# JPEG can be decoded at a reduced size; the other formats cannot.
_MAX_PIXELS = {"JPEG": 60_000_000}
_MAX_PIXELS_DEFAULT = 25_000_000

# A decoded photo takes up to about 100 MB and the server is small.
_one_at_a_time = threading.Lock()


def product_image_variants(data: bytes) -> dict[int, bytes] | None:
    """JPEG bytes for each size, or None when ``data`` is not a usable photo."""
    with _one_at_a_time:
        try:
            return _variants(data)
        except (OSError, SyntaxError, ValueError, struct.error, Image.DecompressionBombError):
            return None


def _variants(data: bytes) -> dict[int, bytes] | None:
    largest = max(PRODUCT_IMAGE_SIZES)
    with Image.open(BytesIO(data), formats=_FORMATS) as source:
        # Checked from the header, before any pixels are decoded.
        limit = _MAX_PIXELS.get(source.format or "", _MAX_PIXELS_DEFAULT)
        if source.width * source.height > limit:
            return None
        source.draft("RGB", (largest * 2, largest * 2))
        source.load()
        ImageOps.exif_transpose(source, in_place=True)
        if source.has_transparency_data:
            rgba = source.convert("RGBA")
            image = Image.new("RGB", rgba.size, "white")
            image.paste(rgba, mask=rgba.getchannel("A"))
        else:
            image = source.convert("RGB")

    variants = {}
    for size in sorted(PRODUCT_IMAGE_SIZES, reverse=True):
        image.thumbnail((size, size), Image.Resampling.LANCZOS)
        out = BytesIO()
        # A new image carries no metadata, so none is written.
        Image.frombytes("RGB", image.size, image.tobytes()).save(
            out, "JPEG", quality=82, optimize=True, progressive=True
        )
        variants[size] = out.getvalue()
    return variants
