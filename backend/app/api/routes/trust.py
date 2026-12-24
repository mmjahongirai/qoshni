"""Reviews, reports, and the moderators' side of both."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.deps.platform_role import require_moderator
from app.api.schemas.trust import (
    AuditEventListResponse,
    AuditEventView,
    BusinessReviewListResponse,
    BusinessReviewView,
    ModerationRequest,
    ReportDecisionRequest,
    ReportListResponse,
    ReportReceipt,
    ReportRequest,
    ReportView,
    ReviewListResponse,
    ReviewReplyRequest,
    ReviewRequest,
    ReviewView,
    TrustErrorResponse,
)
from app.core.database import get_db
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.trust import AdminAuditEvent
from app.domain.business_onboarding import VerificationStatus
from app.domain.trust import REVIEW_LIST_MAX, ReportStatus, ReviewStatus
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import as_utc, utc_now
from app.services.business_profile.service import BusinessProfileError
from app.services.search_discovery.stable_ids import application_id_from_stable_id
from app.services.trust import moderation, reviews
from app.services.trust.reviews import TrustError

router = APIRouter(tags=["reviews"])
moderation_router = APIRouter(prefix="/internal", tags=["moderation"])

_ERRORS = {status: {"model": TrustErrorResponse} for status in (403, 404, 409)}
_LIMIT = Query(default=20, ge=1, le=REVIEW_LIST_MAX)
_OFFSET = Query(default=0, ge=0, le=100_000)


def _error(session: Session, error: TrustError | BusinessProfileError) -> JSONResponse:
    session.rollback()
    code = error.code if isinstance(error, TrustError) else error.code.value
    return JSONResponse(
        status_code=error.http_status,
        content=TrustErrorResponse(code=code, message=error.message).model_dump(),
    )


@router.post(
    "/orders/{order_id}/review", response_model=ReviewView, status_code=201, responses=_ERRORS
)
def post_review(
    order_id: uuid.UUID,
    body: ReviewRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> ReviewView | JSONResponse:
    result = reviews.add_review(
        session, buyer_user_id=principal.user_id, order_id=order_id, request=body, now=utc_now()
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return reviews.review_view(result)


@router.get(
    "/catalog/businesses/{business_stable_id}/reviews",
    response_model=ReviewListResponse,
    responses={404: {"model": TrustErrorResponse}},
)
def get_reviews(
    business_stable_id: str,
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    session: Session = Depends(get_db),
) -> ReviewListResponse | JSONResponse:
    """Open to everyone; authors are not named."""
    application_id = application_id_from_stable_id(business_stable_id)
    application = application_id and session.get(BusinessOnboardingApplication, application_id)
    if not application or application.verification_status != VerificationStatus.VERIFIED.value:
        return _error(session, TrustError(404, "business_not_found", "Business not found."))
    rows = reviews.list_reviews(session, application.id, limit=limit, offset=offset)
    return ReviewListResponse(
        summary=reviews.review_summary(session, application.id),
        reviews=[reviews.review_view(row) for row in rows],
    )


@router.get(
    "/business/{business_id}/reviews",
    response_model=BusinessReviewListResponse,
    responses=_ERRORS,
)
def get_my_business_reviews(
    business_id: uuid.UUID,
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BusinessReviewListResponse | JSONResponse:
    """Hidden reviews are listed too, marked as hidden."""
    result = reviews.reviews_of_my_business(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        limit=limit,
        offset=offset,
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    summary, rows = result
    return BusinessReviewListResponse(
        summary=summary, reviews=[reviews.business_review_view(row) for row in rows]
    )


@router.post(
    "/business/{business_id}/reviews/{review_id}/reply",
    response_model=BusinessReviewView,
    responses=_ERRORS,
)
def post_review_reply(
    business_id: uuid.UUID,
    review_id: uuid.UUID,
    body: ReviewReplyRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BusinessReviewView | JSONResponse:
    result = reviews.reply_to_review(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        review_id=review_id,
        request=body,
        now=utc_now(),
    )
    if isinstance(result, (TrustError, BusinessProfileError)):
        return _error(session, result)
    session.commit()
    return reviews.business_review_view(result)


@router.post(
    "/reports",
    response_model=ReportReceipt,
    responses={404: {"model": TrustErrorResponse}, 429: {"model": TrustErrorResponse}},
)
def post_report(
    body: ReportRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> ReportReceipt | JSONResponse:
    result = moderation.add_report(
        session, reporter_user_id=principal.user_id, request=body, now=utc_now()
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return ReportReceipt(report_id=result.id, status=ReportStatus(result.status))


@moderation_router.get("/reports", response_model=ReportListResponse)
def get_reports(
    status: ReportStatus = ReportStatus.OPEN,
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    _moderator: AuthenticatedPrincipal = Depends(require_moderator),
    session: Session = Depends(get_db),
) -> ReportListResponse:
    return ReportListResponse(
        reports=moderation.list_reports(session, status=status, limit=limit, offset=offset)
    )


@moderation_router.post(
    "/reports/{report_id}/decision", response_model=ReportView, responses=_ERRORS
)
def post_report_decision(
    report_id: uuid.UUID,
    body: ReportDecisionRequest,
    moderator: AuthenticatedPrincipal = Depends(require_moderator),
    session: Session = Depends(get_db),
) -> ReportView | JSONResponse:
    result = moderation.decide_report(
        session,
        actor_user_id=moderator.user_id,
        report_id=report_id,
        request=body,
        now=utc_now(),
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    [view] = moderation.report_views(session, [result])
    return view


def _set_review_status(
    session: Session,
    moderator: AuthenticatedPrincipal,
    review_id: uuid.UUID,
    status: ReviewStatus,
    body: ModerationRequest,
) -> BusinessReviewView | JSONResponse:
    result = moderation.set_review_status(
        session,
        actor_user_id=moderator.user_id,
        review_id=review_id,
        status=status,
        request=body,
        now=utc_now(),
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return reviews.business_review_view(result)


@moderation_router.post(
    "/reviews/{review_id}/hide", response_model=BusinessReviewView, responses=_ERRORS
)
def post_review_hide(
    review_id: uuid.UUID,
    body: ModerationRequest,
    moderator: AuthenticatedPrincipal = Depends(require_moderator),
    session: Session = Depends(get_db),
) -> BusinessReviewView | JSONResponse:
    return _set_review_status(session, moderator, review_id, ReviewStatus.HIDDEN, body)


@moderation_router.post(
    "/reviews/{review_id}/restore", response_model=BusinessReviewView, responses=_ERRORS
)
def post_review_restore(
    review_id: uuid.UUID,
    body: ModerationRequest,
    moderator: AuthenticatedPrincipal = Depends(require_moderator),
    session: Session = Depends(get_db),
) -> BusinessReviewView | JSONResponse:
    return _set_review_status(session, moderator, review_id, ReviewStatus.PUBLISHED, body)


@moderation_router.get("/audit-events", response_model=AuditEventListResponse)
def get_audit_events(
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    _moderator: AuthenticatedPrincipal = Depends(require_moderator),
    session: Session = Depends(get_db),
) -> AuditEventListResponse:
    """What moderators did, newest first. Nothing here can be changed or deleted."""
    rows = session.scalars(
        select(AdminAuditEvent)
        .order_by(AdminAuditEvent.created_at.desc(), AdminAuditEvent.id)
        .limit(limit)
        .offset(offset)
    )
    return AuditEventListResponse(
        events=[
            AuditEventView(
                event_id=row.id,
                actor_user_id=row.actor_user_id,
                action=row.action,
                target_kind=row.target_kind,
                target_id=row.target_id,
                reason_code=row.reason_code,
                note=row.note,
                before=row.before,
                after=row.after,
                created_at=as_utc(row.created_at),
            )
            for row in rows
        ]
    )
