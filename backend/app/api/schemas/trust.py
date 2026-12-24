"""Bodies and answers of reviews, reports and moderation."""

from __future__ import annotations

import uuid
from datetime import datetime
from typing import Annotated, Any

from pydantic import AfterValidator, BaseModel, Field

from app.domain.trust import (
    REVIEW_TEXT_MAX_LENGTH,
    AdminAction,
    AdminReason,
    ReportReason,
    ReportStatus,
    ReportTargetKind,
    ReviewStatus,
)


def _clean(value: str) -> str:
    if "\x00" in value:
        raise ValueError("The text has a character that cannot be stored.")
    return value.strip()


def _clean_or_none(value: str | None) -> str | None:
    return None if value is None else _clean(value) or None


def _not_blank(value: str) -> str:
    cleaned = _clean(value)
    if not cleaned:
        raise ValueError("The text is empty.")
    return cleaned


OptionalText = Annotated[
    str | None, Field(max_length=REVIEW_TEXT_MAX_LENGTH), AfterValidator(_clean_or_none)
]


class TrustErrorResponse(BaseModel):
    code: str
    message: str


class ReviewRequest(BaseModel):
    rating: int = Field(ge=1, le=5, strict=True)
    text: OptionalText = None


class ReviewReplyRequest(BaseModel):
    text: Annotated[
        str, Field(max_length=REVIEW_TEXT_MAX_LENGTH), AfterValidator(_not_blank)
    ]


class ReviewView(BaseModel):
    """Says nothing about who wrote it."""

    review_id: uuid.UUID
    rating: int
    text: str | None
    created_at: datetime
    reply_text: str | None
    replied_at: datetime | None


class BusinessReviewView(ReviewView):
    order_id: uuid.UUID
    status: ReviewStatus


class ReviewSummary(BaseModel):
    count: int
    # One decimal place; null without reviews.
    average: float | None


class ReviewListResponse(BaseModel):
    summary: ReviewSummary
    reviews: list[ReviewView]


class BusinessReviewListResponse(BaseModel):
    summary: ReviewSummary
    reviews: list[BusinessReviewView]


class ReportRequest(BaseModel):
    target_kind: ReportTargetKind
    # A review id, or the stable id of a business.
    target_id: str = Field(min_length=1, max_length=128)
    reason_code: ReportReason
    text: OptionalText = None


class ReportReceipt(BaseModel):
    report_id: uuid.UUID
    status: ReportStatus


class ModerationRequest(BaseModel):
    reason_code: ReportReason
    note: OptionalText = None


class ReportDecisionRequest(ModerationRequest):
    status: ReportStatus


class ReportView(BaseModel):
    """For moderators. The reporter is not named."""

    report_id: uuid.UUID
    target_kind: ReportTargetKind
    target_id: uuid.UUID
    reason_code: ReportReason
    text: str | None
    status: ReportStatus
    created_at: datetime
    decided_at: datetime | None
    business_title: str | None
    review: BusinessReviewView | None


class ReportListResponse(BaseModel):
    reports: list[ReportView]


class AuditEventView(BaseModel):
    event_id: uuid.UUID
    actor_user_id: uuid.UUID
    action: AdminAction
    target_kind: str
    target_id: uuid.UUID
    reason_code: AdminReason
    note: str | None
    before: dict[str, Any]
    after: dict[str, Any]
    created_at: datetime


class AuditEventListResponse(BaseModel):
    events: list[AuditEventView]
