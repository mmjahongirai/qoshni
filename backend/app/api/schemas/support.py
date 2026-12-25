"""Bodies and answers of support tickets and the staff lookups."""

from __future__ import annotations

import uuid
from datetime import datetime
from typing import Annotated

from pydantic import AfterValidator, BaseModel, Field, StringConstraints

from app.api.schemas.trust import _not_blank
from app.domain.platform_roles import PlatformRole
from app.domain.support import SUPPORT_TEXT_MAX_LENGTH, SupportCategory, SupportTicketStatus
from app.domain.trust import AdminReason

SupportText = Annotated[
    str, Field(max_length=SUPPORT_TEXT_MAX_LENGTH), AfterValidator(_not_blank)
]


class SupportTicketRequest(BaseModel):
    category: SupportCategory
    text: SupportText
    order_id: uuid.UUID | None = None


class SupportTicketView(BaseModel):
    ticket_id: uuid.UUID
    category: SupportCategory
    text: str
    order_id: uuid.UUID | None
    status: SupportTicketStatus
    answer_text: str | None
    answered_at: datetime | None
    created_at: datetime


class SupportTicketListResponse(BaseModel):
    tickets: list[SupportTicketView]


class StaffTicketView(SupportTicketView):
    user_id: uuid.UUID


class StaffTicketListResponse(BaseModel):
    tickets: list[StaffTicketView]


class SupportAnswerRequest(BaseModel):
    text: SupportText


class UserSearchRequest(BaseModel):
    """In a body, so the phone number stays out of access logs."""

    phone: Annotated[
        str, StringConstraints(strip_whitespace=True, pattern=r"^\+[1-9][0-9]{7,14}$")
    ]
    reason_code: AdminReason


class BusinessSearchView(BaseModel):
    application_id: uuid.UUID
    title: str | None
    verification_status: str


class BusinessSearchResponse(BaseModel):
    businesses: list[BusinessSearchView]


class UserSearchView(BaseModel):
    user_id: uuid.UUID
    phone: str
    display_name: str | None
    status: str
    created_at: datetime
    order_count: int
    businesses: list[BusinessSearchView]


class StaffOrderLineView(BaseModel):
    title: str
    quantity: int


class StaffOrderView(BaseModel):
    order_id: uuid.UUID
    buyer_user_id: uuid.UUID
    business_title: str | None
    status: str
    payment_status: str
    payment_method: str
    fulfillment_status: str
    fulfillment_type: str
    total_minor: int
    currency_code: str
    created_at: datetime
    lines: list[StaffOrderLineView]


class StaffOrderListResponse(BaseModel):
    orders: list[StaffOrderView]


class MyPlatformRolesResponse(BaseModel):
    roles: list[PlatformRole]
