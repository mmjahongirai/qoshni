"""Request and response bodies for business staff and their invitations."""

from __future__ import annotations

import uuid
from datetime import datetime

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

from app.api.schemas.auth import PhoneE164
from app.domain.business_profile import BUSINESS_BRANCHES_MAX
from app.domain.business_staff import StaffRole, StaffStatus


def _unique_ids(value: list[uuid.UUID] | None) -> list[uuid.UUID] | None:
    return None if value is None else list(dict.fromkeys(value))


class StaffInviteRequest(BaseModel):
    """``branch_ids`` null means every branch."""

    model_config = ConfigDict(extra="forbid")

    phone: PhoneE164
    role: StaffRole
    branch_ids: list[uuid.UUID] | None = Field(
        default=None, min_length=1, max_length=BUSINESS_BRANCHES_MAX
    )

    _unique = field_validator("branch_ids")(_unique_ids)


class StaffUpdateRequest(BaseModel):
    """Only the fields sent are changed."""

    model_config = ConfigDict(extra="forbid")

    role: StaffRole | None = None
    branch_ids: list[uuid.UUID] | None = Field(
        default=None, min_length=1, max_length=BUSINESS_BRANCHES_MAX
    )

    _unique = field_validator("branch_ids")(_unique_ids)

    @model_validator(mode="after")
    def _role_not_null(self) -> "StaffUpdateRequest":
        if "role" in self.model_fields_set and self.role is None:
            raise ValueError("role must not be null")
        return self


class StaffView(BaseModel):
    staff_id: uuid.UUID
    phone: str
    display_name: str | None
    role: StaffRole
    # null means every branch.
    branch_ids: list[uuid.UUID] | None
    status: StaffStatus
    invited_at: datetime
    # Set while the invitation is unanswered.
    invitation_expires_at: datetime | None
    joined_at: datetime | None


class StaffListResponse(BaseModel):
    staff: list[StaffView]


class InvitationView(BaseModel):
    invitation_id: uuid.UUID
    business_name: str
    role: StaffRole
    invited_at: datetime
    expires_at: datetime


class InvitationListResponse(BaseModel):
    invitations: list[InvitationView]
