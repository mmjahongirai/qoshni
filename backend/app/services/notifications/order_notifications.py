"""Create and read in-app notifications for order events.

Notifications are written in the same transaction as the order change, so a
rolled-back transition leaves no notification behind. A dedupe key per
recipient, kind and order keeps replays from writing a second row.
"""

from __future__ import annotations

import uuid
from collections.abc import Iterable
from datetime import UTC, datetime

from sqlalchemy import func, select, update
from sqlalchemy.orm import Session

from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.notifications import UserNotification
from app.domain.notifications import NOTIFICATION_LIST_MAX, NotificationKind
from app.services.business_profile.access import order_staff_user_ids
from app.services.search_discovery.stable_ids import application_id_from_stable_id


def _business_title(application: BusinessOnboardingApplication) -> str | None:
    return application.trade_display_name or application.legal_business_name


def _add_once(
    session: Session,
    *,
    recipient_user_id: uuid.UUID,
    kind: NotificationKind,
    order_id: uuid.UUID,
    total_minor: int,
    currency_code: str,
    application: BusinessOnboardingApplication | None,
) -> None:
    dedupe_key = f"{kind.value}:{order_id}"
    if application is not None:
        dedupe_key = f"{dedupe_key}:{application.id}"
    exists = session.scalar(
        select(UserNotification.id).where(
            UserNotification.recipient_user_id == recipient_user_id,
            UserNotification.dedupe_key == dedupe_key,
        )
    )
    if exists is not None:
        return
    session.add(
        UserNotification(
            recipient_user_id=recipient_user_id,
            kind=kind.value,
            dedupe_key=dedupe_key,
            order_id=order_id,
            business_application_id=application.id if application else None,
            business_title=_business_title(application) if application else None,
            total_minor=total_minor,
            currency_code=currency_code,
        )
    )


def _applications(
    session: Session, business_stable_ids: Iterable[str]
) -> list[BusinessOnboardingApplication]:
    ids = {
        parsed
        for stable_id in business_stable_ids
        if (parsed := application_id_from_stable_id(stable_id)) is not None
    }
    if not ids:
        return []
    rows = session.scalars(
        select(BusinessOnboardingApplication).where(BusinessOnboardingApplication.id.in_(ids))
    ).all()
    return sorted(rows, key=lambda row: str(row.id))


def notify_business_team(
    session: Session,
    *,
    kind: NotificationKind,
    order_id: uuid.UUID,
    business_stable_ids: Iterable[str],
    total_minor: int,
    currency_code: str,
    branch_id: uuid.UUID | None = None,
) -> None:
    """Tell each business in the order: its owner and the staff who can see the order."""
    for application in _applications(session, business_stable_ids):
        staff = order_staff_user_ids(session, application_id=application.id, branch_id=branch_id)
        for recipient in dict.fromkeys([application.owner_user_id, *staff]):
            _add_once(
                session,
                recipient_user_id=recipient,
                kind=kind,
                order_id=order_id,
                total_minor=total_minor,
                currency_code=currency_code,
                application=application,
            )


def notify_buyer(
    session: Session,
    *,
    kind: NotificationKind,
    buyer_user_id: uuid.UUID,
    order_id: uuid.UUID,
    business_stable_ids: Iterable[str],
    total_minor: int,
    currency_code: str,
) -> None:
    applications = _applications(session, business_stable_ids)
    _add_once(
        session,
        recipient_user_id=buyer_user_id,
        kind=kind,
        order_id=order_id,
        total_minor=total_minor,
        currency_code=currency_code,
        application=applications[0] if len(applications) == 1 else None,
    )


def list_notifications(
    session: Session,
    *,
    user_id: uuid.UUID,
    limit: int,
    unread_only: bool = False,
) -> list[UserNotification]:
    bounded = max(1, min(limit, NOTIFICATION_LIST_MAX))
    query = select(UserNotification).where(UserNotification.recipient_user_id == user_id)
    if unread_only:
        query = query.where(UserNotification.read_at.is_(None))
    return list(
        session.scalars(
            query.order_by(UserNotification.created_at.desc(), UserNotification.id).limit(bounded)
        ).all()
    )


def unread_count(session: Session, *, user_id: uuid.UUID) -> int:
    return int(
        session.scalar(
            select(func.count())
            .select_from(UserNotification)
            .where(
                UserNotification.recipient_user_id == user_id,
                UserNotification.read_at.is_(None),
            )
        )
        or 0
    )


def mark_read(
    session: Session, *, user_id: uuid.UUID, notification_id: uuid.UUID
) -> UserNotification | None:
    """Mark one of the user's notifications read. None if it is not theirs."""
    row = session.get(UserNotification, notification_id)
    if row is None or row.recipient_user_id != user_id:
        return None
    if row.read_at is None:
        row.read_at = datetime.now(UTC)
        session.flush()
    return row


def mark_all_read(session: Session, *, user_id: uuid.UUID) -> int:
    result = session.execute(
        update(UserNotification)
        .where(
            UserNotification.recipient_user_id == user_id,
            UserNotification.read_at.is_(None),
        )
        .values(read_at=datetime.now(UTC)),
        execution_options={"synchronize_session": False},
    )
    return int(result.rowcount or 0)
