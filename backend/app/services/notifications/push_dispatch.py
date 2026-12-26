"""Send a push for every notification once its transaction is committed.

A slow or failing Firebase must not hold up an order, so sending happens on a
background thread. A push lost to a restart is not repeated: the message is
still in the app.
"""

from __future__ import annotations

import logging
import uuid
from collections.abc import Callable
from concurrent.futures import ThreadPoolExecutor
from typing import Protocol

from sqlalchemy import event, select
from sqlalchemy.orm import Session, sessionmaker

from app.db.models.notifications import UserNotification
from app.db.models.profile import UserPreferences
from app.services.notifications.fcm import PushResult
from app.services.notifications.push_devices import tokens_for_user, unregister_push_token
from app.services.notifications.push_texts import push_title

logger = logging.getLogger(__name__)

_PENDING = "pending_push_ids"


class PushSender(Protocol):
    def send(self, *, token: str, title: str, body: str, data: dict[str, str]) -> PushResult: ...

    def close(self) -> None: ...


class PushDispatcher:
    """Watches the sessions that ``factory`` makes."""

    def __init__(self, factory: sessionmaker[Session], sender: PushSender) -> None:
        self._factory = factory
        self._sender = sender
        self._executor = ThreadPoolExecutor(max_workers=1, thread_name_prefix="push")
        self._listeners: tuple[tuple[str, Callable[..., None]], ...] = (
            ("after_flush", self._collect),
            ("after_commit", self._hand_over),
            ("after_rollback", self._forget),
        )
        for name, listener in self._listeners:
            event.listen(factory, name, listener)

    def close(self) -> None:
        """Finish what is waiting, then stop."""
        for name, listener in self._listeners:
            event.remove(self._factory, name, listener)
        self._executor.shutdown(wait=True)
        self._sender.close()

    @staticmethod
    def _collect(session: Session, _flush_context: object) -> None:
        for row in session.new:
            if isinstance(row, UserNotification):
                session.info.setdefault(_PENDING, []).append(row.id)

    def _hand_over(self, session: Session) -> None:
        if session.in_nested_transaction():
            return  # Only a savepoint; the rest may still be rolled back.
        for notification_id in session.info.pop(_PENDING, []):
            self._executor.submit(self._send, notification_id)

    @staticmethod
    def _forget(session: Session) -> None:
        session.info.pop(_PENDING, None)

    def _send(self, notification_id: uuid.UUID) -> None:
        try:
            with self._factory() as session:
                self._send_to_devices(session, notification_id)
        except Exception:
            logger.exception("Push for notification %s failed", notification_id)

    def _send_to_devices(self, session: Session, notification_id: uuid.UUID) -> None:
        row = session.get(UserNotification, notification_id)
        if row is None:
            return  # Its savepoint was rolled back, or the account was deleted.
        user_id = row.recipient_user_id
        tokens = [device.token for device in tokens_for_user(session, user_id=user_id)]
        if not tokens:
            return
        language = session.scalar(
            select(UserPreferences.preferred_language).where(UserPreferences.user_id == user_id)
        )
        title = push_title(row.kind, language)
        body = row.business_title or ""
        data = {"notification_id": str(row.id), "kind": row.kind}
        if row.order_id is not None:
            data["order_id"] = str(row.order_id)
        # Give the connection back: the pool is small and Firebase may be slow.
        session.rollback()
        gone = [
            token
            for token in tokens
            if self._sender.send(token=token, title=title, body=body, data=data)
            is PushResult.TOKEN_GONE
        ]
        for token in gone:
            unregister_push_token(session, user_id=user_id, token=token)
        session.commit()
