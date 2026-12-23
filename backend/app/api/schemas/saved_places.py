"""Saved places API schemas."""

from __future__ import annotations

import re
from datetime import datetime
from uuid import UUID

from pydantic import BaseModel, Field, field_validator

from app.domain.saved_places import (
    ADDRESS_PART_LENGTHS,
    SAVED_PLACE_ADDRESS_MAX_LENGTH,
    SAVED_PLACE_LABEL_MAX_LENGTH,
)


class AddressParts(BaseModel):
    region: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["region"])
    district: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["district"])
    mahalla: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["mahalla"])
    street: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["street"])
    house: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["house"])
    entrance: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["entrance"])
    floor: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["floor"])
    apartment: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["apartment"])
    landmark: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["landmark"])
    contact_phone: str | None = Field(default=None, max_length=ADDRESS_PART_LENGTHS["contact_phone"])


class AddressPartsRequest(AddressParts):
    @field_validator(*ADDRESS_PART_LENGTHS)
    @classmethod
    def _blank_is_empty(cls, value: str | None) -> str | None:
        return (value or "").strip() or None

    @field_validator("contact_phone")
    @classmethod
    def _looks_like_a_phone(cls, value: str | None) -> str | None:
        if value is not None and not re.fullmatch(r"\+?[0-9][0-9 ()-]{6,}", value):
            raise ValueError("not a phone number")
        return value


class SavedPlaceView(AddressParts):
    id: UUID
    label: str
    latitude: float
    longitude: float
    address_description: str | None = None
    created_at: datetime
    updated_at: datetime


class SavedPlaceCreateRequest(AddressPartsRequest):
    label: str = Field(min_length=1, max_length=SAVED_PLACE_LABEL_MAX_LENGTH)
    latitude: float
    longitude: float
    address_description: str | None = Field(default=None, max_length=SAVED_PLACE_ADDRESS_MAX_LENGTH)


class SavedPlaceUpdateRequest(AddressPartsRequest):
    """An address part that is sent replaces the old one; null or blank removes it."""

    label: str | None = Field(default=None, min_length=1, max_length=SAVED_PLACE_LABEL_MAX_LENGTH)
    latitude: float | None = None
    longitude: float | None = None
    address_description: str | None = Field(default=None, max_length=SAVED_PLACE_ADDRESS_MAX_LENGTH)
    clear_address_description: bool = False


class SavedPlaceErrorDetail(BaseModel):
    code: str
    message: str


class SavedPlaceErrorResponse(BaseModel):
    error: SavedPlaceErrorDetail
