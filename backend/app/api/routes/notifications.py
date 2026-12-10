"""The signed-in user's in-app notifications."""

from __future__ import annotations

import uuid
from datetime import datetime

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse
from pydantic import BaseModel
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.core.database import get_db
from app.db.models.notifications import UserNotification
from app.domain.notifications import (
    NOTIFICATION_LIST_DEFAULT,
    NOTIFICATION_LIST_MAX,
    NotificationKind,
)
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.checkout.reservation_maintenance import sweep_stale_reservations
from app.services.notifications.order_notifications import (
    list_notifications,
    mark_all_read,
    mark_read,
    unread_count,
)

router = APIRouter(prefix="/notifications", tags=["notifications"])


class NotificationView(BaseModel):
    notification_id: uuid.UUID
    kind: NotificationKind
    order_id: uuid.UUID | None
    business_application_id: uuid.UUID | None
    business_title: str | None
    total_minor: int | None
    currency_code: str | None
    created_at: datetime
    read_at: datetime | None


class NotificationListResponse(BaseModel):
    notifications: list[NotificationView]
    unread_count: int


class MarkAllReadResponse(BaseModel):
    marked: int
    unread_count: int


def _view(row: UserNotification) -> NotificationView:
    return NotificationView(
        notification_id=row.id,
        kind=NotificationKind(row.kind),
        order_id=row.order_id,
        business_application_id=row.business_application_id,
        business_title=row.business_title,
        total_minor=row.total_minor,
        currency_code=row.currency_code,
        created_at=row.created_at,
        read_at=row.read_at,
    )


@router.get("", response_model=NotificationListResponse)
def get_notifications(
    limit: int = Query(default=NOTIFICATION_LIST_DEFAULT, ge=1, le=NOTIFICATION_LIST_MAX),
    unread_only: bool = Query(default=False),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> NotificationListResponse:
    # Expire due holds first so "order expired" notices are not late on a
    # free host where the background sweep may be asleep.
    sweep_stale_reservations(session, worker_id="notifications-read", record=False)
    session.commit()
    rows = list_notifications(
        session, user_id=principal.user_id, limit=limit, unread_only=unread_only
    )
    return NotificationListResponse(
        notifications=[_view(row) for row in rows],
        unread_count=unread_count(session, user_id=principal.user_id),
    )


@router.post(
    "/{notification_id}/read",
    response_model=NotificationView,
    responses={404: {"description": "Not one of your notifications"}},
)
def post_mark_read(
    notification_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> NotificationView | JSONResponse:
    row = mark_read(session, user_id=principal.user_id, notification_id=notification_id)
    if row is None:
        return JSONResponse(
            status_code=404,
            content={"code": "notification_not_found", "message": "Notification not found."},
        )
    session.commit()
    session.refresh(row)
    return _view(row)


@router.post("/read-all", response_model=MarkAllReadResponse)
def post_mark_all_read(
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> MarkAllReadResponse:
    marked = mark_all_read(session, user_id=principal.user_id)
    session.commit()
    return MarkAllReadResponse(
        marked=marked,
        unread_count=unread_count(session, user_id=principal.user_id),
    )
