"""User saved-place validation bounds."""

SAVED_PLACE_LABEL_MAX_LENGTH = 80
SAVED_PLACE_ADDRESS_MAX_LENGTH = 256

# Parts of a delivery address and their longest values. All are optional.
ADDRESS_PART_LENGTHS: dict[str, int] = {
    "region": 80,
    "district": 80,
    "mahalla": 80,
    "street": 120,
    "house": 24,
    "entrance": 16,
    "floor": 16,
    "apartment": 16,
    "landmark": 160,
    # The number the shop or courier may call about a delivery.
    "contact_phone": 24,
}

MIN_LATITUDE = -90.0
MAX_LATITUDE = 90.0
MIN_LONGITUDE = -180.0
MAX_LONGITUDE = 180.0
