"""Who may do what in a business.

Every owner or staff request resolves access here, from the database, so a
removed staff member or a changed role takes effect on the next request.
"""

from __future__ import annotations

import uuid
from dataclasses import dataclass

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import Business
from app.db.models.business_staff import BusinessStaff, BusinessStaffBranch
from app.domain.business_staff import (
    ROLE_PERMISSIONS,
    BusinessPermission,
    BusinessRole,
    StaffStatus,
)


@dataclass(frozen=True, slots=True)
class BusinessAccess:
    role: BusinessRole
    # None means every branch, including orders that have no branch.
    branch_ids: frozenset[uuid.UUID] | None = None

    def can(self, permission: BusinessPermission) -> bool:
        return permission in ROLE_PERMISSIONS[self.role]

    def covers_branch(self, branch_id: uuid.UUID | None) -> bool:
        return self.branch_ids is None or branch_id in self.branch_ids


def staff_branch_ids(session: Session, staff: BusinessStaff) -> frozenset[uuid.UUID] | None:
    if staff.all_branches:
        return None
    return frozenset(
        session.scalars(
            select(BusinessStaffBranch.branch_id).where(BusinessStaffBranch.staff_id == staff.id)
        )
    )


def application_access(
    session: Session, *, user_id: uuid.UUID, application_id: uuid.UUID
) -> BusinessAccess | None:
    """Access to the business behind an application; None for everyone else."""
    owner_user_id = session.scalar(
        select(BusinessOnboardingApplication.owner_user_id).where(
            BusinessOnboardingApplication.id == application_id
        )
    )
    if owner_user_id is None:
        return None
    if owner_user_id == user_id:
        return BusinessAccess(BusinessRole.OWNER)
    staff = session.scalar(
        select(BusinessStaff)
        .join(Business, Business.id == BusinessStaff.business_id)
        .where(
            Business.application_id == application_id,
            BusinessStaff.user_id == user_id,
            BusinessStaff.status == StaffStatus.ACTIVE.value,
        )
        # A long-lived session must not answer from an earlier read.
        .execution_options(populate_existing=True)
    )
    if staff is None:
        return None
    return BusinessAccess(BusinessRole(staff.role), staff_branch_ids(session, staff))


def order_staff_user_ids(
    session: Session, *, application_id: uuid.UUID, branch_id: uuid.UUID | None
) -> list[uuid.UUID]:
    """Active staff who can see an order of this branch."""
    rows = session.scalars(
        select(BusinessStaff)
        .join(Business, Business.id == BusinessStaff.business_id)
        .where(
            Business.application_id == application_id,
            BusinessStaff.status == StaffStatus.ACTIVE.value,
        )
        .order_by(BusinessStaff.created_at, BusinessStaff.id)
    ).all()
    result: list[uuid.UUID] = []
    for staff in rows:
        access = BusinessAccess(BusinessRole(staff.role), staff_branch_ids(session, staff))
        if (
            staff.user_id is not None
            and access.can(BusinessPermission.ORDERS)
            and access.covers_branch(branch_id)
        ):
            result.append(staff.user_id)
    return result
