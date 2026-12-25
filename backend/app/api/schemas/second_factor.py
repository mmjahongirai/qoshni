"""Contracts of the staff second sign-in step."""

from __future__ import annotations

from pydantic import BaseModel, Field

from app.services.platform_admin.second_factor import CODE_DIGITS


class SecondFactorStatusResponse(BaseModel):
    required: bool
    connected: bool
    verified: bool


class SecondFactorSetupResponse(BaseModel):
    key: str
    otpauth_uri: str


class SecondFactorCodeRequest(BaseModel):
    code: str = Field(pattern=rf"^[0-9]{{{CODE_DIGITS}}}$")
