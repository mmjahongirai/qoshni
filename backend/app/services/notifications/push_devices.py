"""Keep each user's push device tokens.

A token identifies one app install. It belongs to whoever signed in on that
device last, so registering an existing token moves it to the caller. Each
user keeps at most ``PUSH_TOKENS_PER_USER_MAX`` tokens; the least recently
seen ones are dropped first.
"""

from __future__ import annotations

import uuid
from datetime import UTC, datetime

from sqlalchemy import delete, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.db.models.push_devices import PushDeviceToken
from app.domain.push_devices import PUSH_TOKENS_PER_USER_MAX, PushPlatform


def _upsert(
    session: Session,
    *,
    user_id: uuid.UUID,
    token: str,
    platform: PushPlatform,
    now: datetime,
) -> None:
    row = session.scalar(select(PushDeviceToken).where(PushDeviceToken.token == token))
    if row is None:
        session.add(
            PushDeviceToken(
                user_id=user_id,
                token=token,
                platform=platform.value,
                created_at=now,
                last_seen_at=now,
            )
        )
    else:
        row.user_id = user_id
        row.platform = platform.value
        row.last_seen_at = now
    session.flush()


def _trim(session: Session, *, user_id: uuid.UUID) -> None:
    keep = select(PushDeviceToken.id).where(PushDeviceToken.user_id == user_id).order_by(
        PushDeviceToken.last_seen_at.desc(), PushDeviceToken.id
    ).limit(PUSH_TOKENS_PER_USER_MAX)
    session.execute(
        delete(PushDeviceToken).where(
            PushDeviceToken.user_id == user_id,
            PushDeviceToken.id.not_in(keep.scalar_subquery()),
        ),
        execution_options={"synchronize_session": False},
    )


def register_push_token(
    session: Session,
    *,
    user_id: uuid.UUID,
    token: str,
    platform: PushPlatform,
    now: datetime | None = None,
) -> None:
    """Attach ``token`` to ``user_id``. The caller commits."""
    moment = now or datetime.now(UTC)
    savepoint = session.begin_nested()
    try:
        _upsert(session, user_id=user_id, token=token, platform=platform, now=moment)
        savepoint.commit()
    except IntegrityError:
        # Another request inserted the same token first; take it over instead.
        savepoint.rollback()
        _upsert(session, user_id=user_id, token=token, platform=platform, now=moment)
    _trim(session, user_id=user_id)


def unregister_push_token(session: Session, *, user_id: uuid.UUID, token: str) -> None:
    """Forget ``token`` if it is the caller's. Someone else's token is left alone."""
    session.execute(
        delete(PushDeviceToken).where(
            PushDeviceToken.user_id == user_id,
            PushDeviceToken.token == token,
        ),
        execution_options={"synchronize_session": False},
    )


def tokens_for_user(session: Session, *, user_id: uuid.UUID) -> list[PushDeviceToken]:
    return list(
        session.scalars(
            select(PushDeviceToken)
            .where(PushDeviceToken.user_id == user_id)
            .order_by(PushDeviceToken.last_seen_at.desc(), PushDeviceToken.id)
        ).all()
    )
