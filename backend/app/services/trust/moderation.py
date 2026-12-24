"""Reports from users, and what moderators decide. Every decision is recorded."""

from __future__ import annotations

import uuid
from datetime import datetime, timedelta

from sqlalchemy import func, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.schemas.trust import ModerationRequest, ReportDecisionRequest, ReportRequest, ReportView
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.trust import AdminAuditEvent, Report, Review
from app.domain.trust import (
    REPORTS_PER_DAY_MAX,
    AdminAction,
    ReportReason,
    ReportStatus,
    ReportTargetKind,
    ReviewStatus,
)
from app.services.auth.time_utils import as_utc
from app.services.search_discovery.stable_ids import application_id_from_stable_id
from app.services.trust.reviews import REVIEW_NOT_FOUND, TrustError, business_review_view

TARGET_NOT_FOUND = TrustError(404, "target_not_found", "There is nothing to report here.")
TOO_MANY_REPORTS = TrustError(429, "too_many_reports", "Too many reports today.")
REPORT_NOT_FOUND = TrustError(404, "report_not_found", "Report not found.")
REPORT_DECIDED = TrustError(409, "report_already_decided", "This report was already decided.")
DECISION_NEEDED = TrustError(422, "decision_needed", "Choose resolved or dismissed.")


def _target_id(session: Session, request: ReportRequest) -> uuid.UUID | None:
    if request.target_kind == ReportTargetKind.BUSINESS:
        application_id = application_id_from_stable_id(request.target_id)
        found = application_id and session.get(BusinessOnboardingApplication, application_id)
        return found.id if found else None
    try:
        review = session.get(Review, uuid.UUID(request.target_id))
    except ValueError:
        return None
    if review is None or review.status != ReviewStatus.PUBLISHED.value:
        return None
    return review.id


def add_report(
    session: Session, *, reporter_user_id: uuid.UUID, request: ReportRequest, now: datetime
) -> Report | TrustError:
    """Put a report in the moderators' queue; a repeat returns the open one."""
    target_id = _target_id(session, request)
    if target_id is None:
        return TARGET_NOT_FOUND
    open_one = select(Report).where(
        Report.reporter_user_id == reporter_user_id,
        Report.target_kind == request.target_kind.value,
        Report.target_id == target_id,
        Report.status == ReportStatus.OPEN.value,
    )
    existing = session.scalar(open_one)
    if existing is not None:
        return existing
    recent = session.scalar(
        select(func.count())
        .select_from(Report)
        .where(
            Report.reporter_user_id == reporter_user_id,
            Report.created_at > now - timedelta(days=1),
        )
    )
    if recent >= REPORTS_PER_DAY_MAX:
        return TOO_MANY_REPORTS
    report = Report(
        reporter_user_id=reporter_user_id,
        target_kind=request.target_kind.value,
        target_id=target_id,
        reason_code=request.reason_code.value,
        text=request.text,
        status=ReportStatus.OPEN.value,
        created_at=now,
    )
    try:
        with session.begin_nested():
            session.add(report)
            session.flush()
    except IntegrityError:
        return session.scalars(open_one).one()
    return report


def _record(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    action: AdminAction,
    target: Review | Report,
    request: ModerationRequest,
    before: str,
    now: datetime,
) -> None:
    session.add(
        AdminAuditEvent(
            actor_user_id=actor_user_id,
            action=action.value,
            target_kind="review" if isinstance(target, Review) else "report",
            target_id=target.id,
            reason_code=request.reason_code.value,
            note=request.note,
            before={"status": before},
            after={"status": target.status},
            created_at=now,
        )
    )


def _decide(
    session: Session,
    report: Report,
    status: ReportStatus,
    *,
    actor_user_id: uuid.UUID,
    request: ModerationRequest,
    now: datetime,
) -> None:
    before, report.status = report.status, status.value
    report.decided_at = now
    _record(
        session,
        actor_user_id=actor_user_id,
        action=(
            AdminAction.REPORT_RESOLVED
            if status == ReportStatus.RESOLVED
            else AdminAction.REPORT_DISMISSED
        ),
        target=report,
        request=request,
        before=before,
        now=now,
    )


def set_review_status(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    review_id: uuid.UUID,
    status: ReviewStatus,
    request: ModerationRequest,
    now: datetime,
) -> Review | TrustError:
    """Hide a review or show it again. Hiding settles the open reports about it."""
    review = session.get(Review, review_id, with_for_update=True)
    if review is None:
        return REVIEW_NOT_FOUND
    if review.status == status.value:
        return review
    before, review.status = review.status, status.value
    hiding = status == ReviewStatus.HIDDEN
    _record(
        session,
        actor_user_id=actor_user_id,
        action=AdminAction.REVIEW_HIDDEN if hiding else AdminAction.REVIEW_RESTORED,
        target=review,
        request=request,
        before=before,
        now=now,
    )
    if hiding:
        for report in session.scalars(
            select(Report)
            .where(
                Report.target_kind == ReportTargetKind.REVIEW.value,
                Report.target_id == review.id,
                Report.status == ReportStatus.OPEN.value,
            )
            .with_for_update()
        ).all():
            _decide(
                session,
                report,
                ReportStatus.RESOLVED,
                actor_user_id=actor_user_id,
                request=request,
                now=now,
            )
    session.flush()
    return review


def decide_report(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    report_id: uuid.UUID,
    request: ReportDecisionRequest,
    now: datetime,
) -> Report | TrustError:
    if request.status == ReportStatus.OPEN:
        return DECISION_NEEDED
    report = session.get(Report, report_id, with_for_update=True)
    if report is None:
        return REPORT_NOT_FOUND
    if report.status != ReportStatus.OPEN.value:
        return REPORT_DECIDED
    _decide(
        session, report, request.status, actor_user_id=actor_user_id, request=request, now=now
    )
    session.flush()
    return report


def report_views(session: Session, reports: list[Report]) -> list[ReportView]:
    def loaded(model, ids: set[uuid.UUID]) -> dict:
        if not ids:
            return {}
        return {row.id: row for row in session.scalars(select(model).where(model.id.in_(ids)))}

    review_kind = ReportTargetKind.REVIEW.value
    reviews = loaded(Review, {r.target_id for r in reports if r.target_kind == review_kind})
    businesses = loaded(
        BusinessOnboardingApplication,
        {r.target_id for r in reports if r.target_kind != review_kind}
        | {review.business_application_id for review in reviews.values()},
    )

    def view(report: Report) -> ReportView:
        review = reviews.get(report.target_id)
        shop = businesses.get(review.business_application_id if review else report.target_id)
        return ReportView(
            report_id=report.id,
            target_kind=ReportTargetKind(report.target_kind),
            target_id=report.target_id,
            reason_code=ReportReason(report.reason_code),
            text=report.text,
            status=ReportStatus(report.status),
            created_at=as_utc(report.created_at),
            decided_at=None if report.decided_at is None else as_utc(report.decided_at),
            business_title=(
                None if shop is None else shop.trade_display_name or shop.legal_business_name
            ),
            review=None if review is None else business_review_view(review),
        )

    return [view(report) for report in reports]


def list_reports(
    session: Session, *, status: ReportStatus, limit: int, offset: int
) -> list[ReportView]:
    """Open reports oldest first, so none waits forever; decided ones newest first."""
    order = Report.created_at if status == ReportStatus.OPEN else Report.decided_at.desc()
    rows = session.scalars(
        select(Report)
        .where(Report.status == status.value)
        .order_by(order, Report.id)
        .limit(limit)
        .offset(offset)
    ).all()
    return report_views(session, list(rows))
