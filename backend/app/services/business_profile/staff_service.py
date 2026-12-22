"""Invite, change and remove business staff; answer an invitation.

An invitation belongs to a phone number. The person sees it after signing in
with that number, which proves they hold it. The owner is never told whether
the number already has an account.
"""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import delete, func, select
from sqlalchemy.orm import Session

from app.api.schemas.business_staff import (
    InvitationView,
    StaffInviteRequest,
    StaffUpdateRequest,
    StaffView,
)
from app.db.models.business_profile import Business, BusinessBranch
from app.db.models.business_staff import BusinessStaff, BusinessStaffBranch
from app.db.models.identity import User
from app.db.models.profile import UserProfile
from app.domain.business_profile import BusinessStatus
from app.domain.business_staff import (
    BUSINESS_STAFF_MAX,
    STAFF_INVITATION_TTL,
    BusinessPermission,
    StaffRole,
    StaffStatus,
)
from app.services.auth.time_utils import as_utc, utc_now
from app.services.business_profile.access import staff_branch_ids
from app.services.business_profile.service import (
    BusinessProfileError,
    BusinessProfileErrorCode,
    accessible_business,
    active_business,
)


def _error(code: BusinessProfileErrorCode, message: str) -> BusinessProfileError:
    return BusinessProfileError(code, message)


def _staff_view(session: Session, staff: BusinessStaff) -> StaffView:
    name = None
    if staff.status == StaffStatus.ACTIVE.value:
        name = session.scalar(
            select(UserProfile.display_name).where(UserProfile.user_id == staff.user_id)
        )
    branch_ids = staff_branch_ids(session, staff)
    invited = staff.status == StaffStatus.INVITED.value
    return StaffView(
        staff_id=staff.id,
        phone=staff.phone_e164,
        display_name=name,
        role=StaffRole(staff.role),
        branch_ids=None if branch_ids is None else sorted(branch_ids, key=str),
        status=StaffStatus(staff.status),
        invited_at=as_utc(staff.invited_at),
        invitation_expires_at=as_utc(staff.invited_at) + STAFF_INVITATION_TTL if invited else None,
        joined_at=None if staff.joined_at is None else as_utc(staff.joined_at),
    )


def _set_branches(
    session: Session, staff: BusinessStaff, branch_ids: list[uuid.UUID] | None
) -> BusinessProfileError | None:
    """Replace the branch limit. Every branch must belong to the business."""
    if branch_ids is not None:
        known = session.scalar(
            select(func.count())
            .select_from(BusinessBranch)
            .where(
                BusinessBranch.id.in_(branch_ids),
                BusinessBranch.business_id == staff.business_id,
            )
        )
        if known != len(branch_ids):
            return _error(BusinessProfileErrorCode.BRANCH_NOT_FOUND, "Branch not found.")
    session.execute(delete(BusinessStaffBranch).where(BusinessStaffBranch.staff_id == staff.id))
    staff.all_branches = branch_ids is None
    session.add_all(
        BusinessStaffBranch(staff_id=staff.id, branch_id=branch_id)
        for branch_id in branch_ids or []
    )
    return None


def list_staff(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> list[StaffView] | BusinessProfileError:
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.STAFF,
    )
    if isinstance(found, BusinessProfileError):
        return found
    rows = session.scalars(
        select(BusinessStaff)
        .where(
            BusinessStaff.business_id == business_id,
            BusinessStaff.status != StaffStatus.REMOVED.value,
        )
        .order_by(BusinessStaff.created_at, BusinessStaff.id)
    ).all()
    return [_staff_view(session, staff) for staff in rows]


def invite_staff(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    request: StaffInviteRequest,
) -> StaffView | BusinessProfileError:
    """Invite a number, or renew its unanswered or ended invitation."""
    # The business row is locked, so invitations of one business run in turn.
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.STAFF,
    )
    if isinstance(found, BusinessProfileError):
        return found
    owner_phone = session.scalar(select(User.phone_e164).where(User.id == actor_user_id))
    if request.phone == owner_phone:
        return _error(
            BusinessProfileErrorCode.STAFF_IS_OWNER, "The owner cannot be invited as staff."
        )
    staff = session.scalar(
        select(BusinessStaff)
        .where(
            BusinessStaff.business_id == business_id,
            BusinessStaff.phone_e164 == request.phone,
        )
        .with_for_update()
    )
    if staff is not None and staff.status == StaffStatus.ACTIVE.value:
        return _error(
            BusinessProfileErrorCode.STAFF_EXISTS, "This number already works for the business."
        )
    if staff is None or staff.status == StaffStatus.REMOVED.value:
        count = session.scalar(
            select(func.count())
            .select_from(BusinessStaff)
            .where(
                BusinessStaff.business_id == business_id,
                BusinessStaff.status != StaffStatus.REMOVED.value,
            )
        )
        if (count or 0) >= BUSINESS_STAFF_MAX:
            return _error(
                BusinessProfileErrorCode.STAFF_LIMIT_REACHED,
                f"A business can have at most {BUSINESS_STAFF_MAX} staff.",
            )
    if staff is None:
        staff = BusinessStaff(id=uuid.uuid4(), business_id=business_id, phone_e164=request.phone)
        session.add(staff)
    staff.role = request.role.value
    staff.status = StaffStatus.INVITED.value
    staff.all_branches = request.branch_ids is None
    staff.user_id = None
    staff.invited_at = utc_now()
    staff.joined_at = None
    staff.removed_at = None
    session.flush()
    error = _set_branches(session, staff, request.branch_ids)
    if error is not None:
        return error
    session.flush()
    return _staff_view(session, staff)


def _managed_staff(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    staff_id: uuid.UUID,
) -> BusinessStaff | BusinessProfileError:
    # Removing access must work even while the business is suspended.
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.STAFF,
    )
    if isinstance(found, BusinessProfileError):
        return found
    staff = session.scalar(
        select(BusinessStaff)
        .where(
            BusinessStaff.id == staff_id,
            BusinessStaff.business_id == business_id,
            BusinessStaff.status != StaffStatus.REMOVED.value,
        )
        .with_for_update()
    )
    if staff is None:
        return _error(BusinessProfileErrorCode.STAFF_NOT_FOUND, "Staff member not found.")
    return staff


def update_staff(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    staff_id: uuid.UUID,
    request: StaffUpdateRequest,
) -> StaffView | BusinessProfileError:
    staff = _managed_staff(
        session, actor_user_id=actor_user_id, business_id=business_id, staff_id=staff_id
    )
    if isinstance(staff, BusinessProfileError):
        return staff
    if request.role is not None:
        staff.role = request.role.value
    if "branch_ids" in request.model_fields_set:
        error = _set_branches(session, staff, request.branch_ids)
        if error is not None:
            return error
    session.flush()
    return _staff_view(session, staff)


def _remove(session: Session, staff: BusinessStaff, now: datetime) -> None:
    staff.status = StaffStatus.REMOVED.value
    staff.removed_at = now
    session.flush()


def remove_staff(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    staff_id: uuid.UUID,
) -> BusinessProfileError | None:
    """End access or withdraw the invitation. Takes effect on the next request."""
    staff = _managed_staff(
        session, actor_user_id=actor_user_id, business_id=business_id, staff_id=staff_id
    )
    if isinstance(staff, BusinessProfileError):
        return staff
    _remove(session, staff, utc_now())
    return None


def _open_invitations(user_phone: str, now: datetime):
    """Unexpired invitations of an operating business for this number."""
    return (
        select(BusinessStaff, Business)
        .join(Business, Business.id == BusinessStaff.business_id)
        .where(
            BusinessStaff.phone_e164 == user_phone,
            BusinessStaff.status == StaffStatus.INVITED.value,
            BusinessStaff.invited_at > now - STAFF_INVITATION_TTL,
            Business.status == BusinessStatus.ACTIVE.value,
        )
    )


def list_invitations(session: Session, *, user_id: uuid.UUID) -> list[InvitationView]:
    phone = session.scalar(select(User.phone_e164).where(User.id == user_id))
    if phone is None:
        return []
    rows = session.execute(
        _open_invitations(phone, utc_now()).order_by(BusinessStaff.invited_at, BusinessStaff.id)
    ).all()
    return [
        InvitationView(
            invitation_id=staff.id,
            business_name=business.display_name,
            role=StaffRole(staff.role),
            invited_at=as_utc(staff.invited_at),
            expires_at=as_utc(staff.invited_at) + STAFF_INVITATION_TTL,
        )
        for staff, business in rows
    ]


def answer_invitation(
    session: Session, *, user_id: uuid.UUID, invitation_id: uuid.UUID, accept: bool
) -> BusinessProfileError | None:
    now = utc_now()
    missing = _error(BusinessProfileErrorCode.INVITATION_NOT_FOUND, "Invitation not found.")
    phone = session.scalar(select(User.phone_e164).where(User.id == user_id))
    if phone is None:
        return missing
    row = session.execute(
        _open_invitations(phone, now)
        .where(BusinessStaff.id == invitation_id)
        .with_for_update(of=BusinessStaff)
    ).first()
    if row is None:
        return missing
    staff = row[0]
    if not accept:
        _remove(session, staff, now)
        return None
    staff.user_id = user_id
    staff.status = StaffStatus.ACTIVE.value
    staff.joined_at = now
    session.flush()
    return None
