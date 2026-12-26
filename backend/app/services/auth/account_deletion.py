"""Self-service account deletion (App Store / Google Play requirement).

The user row is not hard-deleted: orders, payments and audit rows point at it
and a shop keeps its own sales history. Instead the account is anonymised:

* the phone number is replaced by a random tombstone, so the number is freed
  and signing in with it later starts a brand-new account;
* status becomes ``disabled`` and every session is revoked;
* profile, preferences, saved places, notifications, push device tokens,
  staff memberships and pending OTP challenges for the phone are deleted;
* orders still waiting for the shop are cancelled, releasing their stock;
* questions to support and the record of consent are deleted;
* the words of reviews and reports are erased; the stars stay, unnamed as before.

Orders already decided keep their price snapshots for the shop's records but
no longer link to a phone number.

Business owners and accounts with money in a wallet are refused: those need
a support-assisted closure (shop hand-over, payout), not a button.
"""

from __future__ import annotations

import secrets
import uuid
from dataclasses import dataclass
from enum import StrEnum

from sqlalchemy import delete, null, or_, select, update
from sqlalchemy.orm import Session

from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_staff import BusinessStaff
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.identity import AuthSession, OtpChallenge, User
from app.db.models.legal import UserConsent
from app.db.models.notifications import UserNotification
from app.db.models.profile import UserPreferences, UserProfile
from app.db.models.push_devices import PushDeviceToken
from app.db.models.saved_places import UserSavedPlace
from app.db.models.staff_second_factor import StaffSecondFactor
from app.db.models.support import SupportTicket
from app.db.models.trust import Report, Review
from app.db.models.wallet import Wallet
from app.domain.identity import AccountStatus, AuthAuditEventType, SessionRevocationReason
from app.domain.order_lifecycle import ConsumerOrderStatus
from app.domain.wallet import WalletOwnerType
from app.services.auth.audit import record_auth_event
from app.services.auth.time_utils import utc_now
from app.services.checkout.sql_order_repository import SqlOrderLifecycleService


class AccountDeletionOutcome(StrEnum):
    DELETED = "deleted"
    NOT_FOUND = "not_found"
    OWNS_BUSINESS = "owns_business"
    WALLET_NOT_EMPTY = "wallet_not_empty"


@dataclass(frozen=True)
class AccountDeletionResult:
    outcome: AccountDeletionOutcome
    cancelled_order_count: int = 0


_TOMBSTONE_PREFIX = "x"


def _phone_tombstone() -> str:
    """A unique value that can never be a real E.164 number (no leading '+')."""
    return _TOMBSTONE_PREFIX + secrets.token_hex(7)  # 15 chars, fits the column


def delete_account(
    session: Session,
    *,
    user_id: uuid.UUID,
    correlation_id: str | None = None,
) -> AccountDeletionResult:
    """Anonymise the account. The caller commits on ``DELETED``."""
    user = session.scalar(select(User).where(User.id == user_id).with_for_update())
    if user is None:
        return AccountDeletionResult(AccountDeletionOutcome.NOT_FOUND)

    owns_business = session.scalar(
        select(BusinessOnboardingApplication.id)
        .where(BusinessOnboardingApplication.owner_user_id == user_id)
        .limit(1)
    )
    if owns_business is not None:
        return AccountDeletionResult(AccountDeletionOutcome.OWNS_BUSINESS)

    wallets = session.scalars(
        select(Wallet).where(
            Wallet.owner_type == WalletOwnerType.USER.value,
            Wallet.owner_id == user_id,
        )
    ).all()
    if any(w.available_minor or w.hold_minor or w.pending_minor for w in wallets):
        return AccountDeletionResult(AccountDeletionOutcome.WALLET_NOT_EMPTY)

    lifecycle = SqlOrderLifecycleService(session)
    pending_ids = session.scalars(
        select(ConsumerOrder.id).where(
            ConsumerOrder.buyer_user_id == user_id,
            ConsumerOrder.status == ConsumerOrderStatus.PENDING_ACCEPTANCE.value,
        )
    ).all()
    cancelled = 0
    for order_id in pending_ids:
        record = lifecycle.cancel_order(
            buyer_user_id=user_id,
            order_id=order_id,
            reason="buyer_account_deleted",
        )
        if record is not None and record.status == ConsumerOrderStatus.CANCELLED:
            cancelled += 1

    now = utc_now()
    for auth_session in session.scalars(
        select(AuthSession).where(AuthSession.user_id == user_id, AuthSession.revoked_at.is_(None))
    ):
        auth_session.revoked_at = now
        auth_session.revoked_reason = SessionRevocationReason.ACCOUNT_STATUS_CHANGE.value
        record_auth_event(
            session,
            event_type=AuthAuditEventType.SESSION_REVOKED,
            user_id=user_id,
            target_type="auth_session",
            target_id=auth_session.id,
            correlation_id=correlation_id,
            details={
                "reason": SessionRevocationReason.ACCOUNT_STATUS_CHANGE.value,
                "account_deleted": True,
            },
        )

    phone = user.phone_e164
    session.execute(delete(OtpChallenge).where(OtpChallenge.phone_e164 == phone))
    session.execute(delete(UserProfile).where(UserProfile.user_id == user_id))
    session.execute(delete(UserPreferences).where(UserPreferences.user_id == user_id))
    session.execute(delete(StaffSecondFactor).where(StaffSecondFactor.user_id == user_id))
    session.execute(delete(UserConsent).where(UserConsent.user_id == user_id))
    session.execute(delete(SupportTicket).where(SupportTicket.user_id == user_id))
    session.execute(update(Review).where(Review.author_user_id == user_id).values(text=None))
    session.execute(update(Report).where(Report.reporter_user_id == user_id).values(text=None))
    # Orders stay for the shops' records, without the buyer's address and phone.
    session.execute(
        update(ConsumerOrder)
        .where(ConsumerOrder.buyer_user_id == user_id)
        .values(delivery_address=null())
        .execution_options(synchronize_session=False)
    )
    session.execute(delete(UserSavedPlace).where(UserSavedPlace.user_id == user_id))
    session.execute(delete(UserNotification).where(UserNotification.recipient_user_id == user_id))
    session.execute(delete(PushDeviceToken).where(PushDeviceToken.user_id == user_id))

    # Staff access and open invitations go too; the number may get a new holder.
    session.execute(
        delete(BusinessStaff).where(
            or_(BusinessStaff.user_id == user_id, BusinessStaff.phone_e164 == phone)
        )
    )

    user.phone_e164 = _phone_tombstone()
    user.phone_verified_at = None
    user.status = AccountStatus.DISABLED.value
    session.flush()
    return AccountDeletionResult(AccountDeletionOutcome.DELETED, cancelled_order_count=cancelled)
