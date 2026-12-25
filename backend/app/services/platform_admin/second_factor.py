"""One-time codes from an authenticator app (RFC 6238) for staff."""

from __future__ import annotations

import base64
import hashlib
import hmac
import secrets
import uuid
from datetime import datetime, timedelta
from urllib.parse import quote

from sqlalchemy.orm import Session

from app.core.auth.secrets import require_digest_key
from app.core.config import Settings
from app.db.models.identity import AuthSession
from app.db.models.staff_second_factor import StaffSecondFactor
from app.services.auth.time_utils import as_utc
from app.services.trust.reviews import TrustError

CODE_DIGITS = 6
_STEP_SECONDS = 30
_MAX_FAILURES = 5
_LOCK = timedelta(minutes=15)
_VALID_FOR = timedelta(hours=12)

ALREADY_SET_UP = TrustError(409, "already_set_up", "An authenticator app is already connected.")
NOT_SET_UP = TrustError(409, "not_set_up", "Connect an authenticator app first.")
WRONG_CODE = TrustError(400, "wrong_code", "The code is not right.")
LOCKED = TrustError(429, "second_factor_locked", "Too many wrong codes. Try again in 15 minutes.")


def _secret(settings: Settings, factor: StaffSecondFactor) -> bytes:
    message = f"staff_totp:{factor.user_id}:{factor.salt}".encode()
    return hmac.new(require_digest_key(settings), message, hashlib.sha256).digest()[:20]


def code_at(secret: bytes, step: int) -> str:
    digest = hmac.new(secret, step.to_bytes(8, "big"), hashlib.sha1).digest()
    start = digest[-1] & 0x0F
    number = int.from_bytes(digest[start : start + 4], "big") & 0x7FFFFFFF
    return str(number % 10**CODE_DIGITS).zfill(CODE_DIGITS)


def is_connected(session: Session, user_id: uuid.UUID) -> bool:
    factor = session.get(StaffSecondFactor, user_id)
    return factor is not None and factor.confirmed_at is not None


def is_verified(session: Session, session_id: uuid.UUID, now: datetime) -> bool:
    row = session.get(AuthSession, session_id)
    return (
        row is not None
        and row.second_factor_at is not None
        and as_utc(row.second_factor_at) + _VALID_FOR > now
    )


def set_up(
    session: Session, settings: Settings, *, user_id: uuid.UUID
) -> tuple[str, str] | TrustError:
    """A new secret and its otpauth link. Nothing counts until a code confirms it."""
    factor = session.get(StaffSecondFactor, user_id, with_for_update=True)
    if factor is None:
        factor = StaffSecondFactor(user_id=user_id, salt="")
        session.add(factor)
    elif factor.confirmed_at is not None:
        return ALREADY_SET_UP
    factor.salt = secrets.token_hex(32)
    key = base64.b32encode(_secret(settings, factor)).decode()
    issuer = quote("QO'SHNI")
    session.flush()
    return key, f"otpauth://totp/{issuer}:staff?secret={key}&issuer={issuer}"


def verify(
    session: Session,
    settings: Settings,
    *,
    user_id: uuid.UUID,
    session_id: uuid.UUID,
    code: str,
    now: datetime,
) -> TrustError | None:
    """The caller commits even on refusal: wrong tries must be counted."""
    factor = session.get(StaffSecondFactor, user_id, with_for_update=True)
    if factor is None:
        return NOT_SET_UP
    if factor.locked_until is not None and as_utc(factor.locked_until) > now:
        return LOCKED
    secret = _secret(settings, factor)
    current = int(now.timestamp()) // _STEP_SECONDS
    # One step either way for a phone whose clock is a little off.
    matched = next(
        (
            step
            for step in range(current - 1, current + 2)
            if step > factor.last_used_step and hmac.compare_digest(code_at(secret, step), code)
        ),
        None,
    )
    if matched is None:
        factor.failed_attempts += 1
        if factor.failed_attempts >= _MAX_FAILURES:
            factor.failed_attempts = 0
            factor.locked_until = now + _LOCK
            return LOCKED
        return WRONG_CODE
    factor.last_used_step = matched
    factor.failed_attempts = 0
    factor.locked_until = None
    if factor.confirmed_at is None:
        factor.confirmed_at = now
    session.get_one(AuthSession, session_id).second_factor_at = now
    return None
