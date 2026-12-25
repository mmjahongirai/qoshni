"""Every staff action leaves a row that nobody edits."""

from __future__ import annotations

import uuid
from datetime import datetime
from typing import Any

from sqlalchemy.orm import Session

from app.db.models.trust import AdminAuditEvent
from app.domain.trust import AdminAction, AdminReason, ReportReason


def record_admin_action(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    action: AdminAction,
    target_kind: str,
    target_id: uuid.UUID,
    reason: AdminReason | ReportReason,
    now: datetime,
    note: str | None = None,
    before: dict[str, Any] | None = None,
    after: dict[str, Any] | None = None,
) -> None:
    session.add(
        AdminAuditEvent(
            actor_user_id=actor_user_id,
            action=action.value,
            target_kind=target_kind,
            target_id=target_id,
            reason_code=reason.value,
            note=note,
            before=before or {},
            after=after or {},
            created_at=now,
        )
    )
