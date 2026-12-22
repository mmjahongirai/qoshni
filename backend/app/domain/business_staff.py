"""Business staff roles and what each role may do (architecture section 08)."""

from __future__ import annotations

from datetime import timedelta
from enum import StrEnum


class BusinessRole(StrEnum):
    """``owner`` comes from the verified application and is never invited."""

    OWNER = "owner"
    MANAGER = "manager"
    OPERATOR = "operator"


class StaffRole(StrEnum):
    """Roles an owner can give to someone else."""

    MANAGER = "manager"
    OPERATOR = "operator"


class StaffStatus(StrEnum):
    INVITED = "invited"
    ACTIVE = "active"
    REMOVED = "removed"


class BusinessPermission(StrEnum):
    VIEW = "view"
    ORDERS = "orders"
    CATALOG = "catalog"
    BRANCH_EDIT = "branch_edit"
    BRANCH_CREATE = "branch_create"
    STAFF = "staff"


ROLE_PERMISSIONS: dict[BusinessRole, frozenset[BusinessPermission]] = {
    BusinessRole.OWNER: frozenset(BusinessPermission),
    BusinessRole.MANAGER: frozenset(
        {
            BusinessPermission.VIEW,
            BusinessPermission.ORDERS,
            BusinessPermission.CATALOG,
            BusinessPermission.BRANCH_EDIT,
        }
    ),
    BusinessRole.OPERATOR: frozenset({BusinessPermission.VIEW, BusinessPermission.ORDERS}),
}

BUSINESS_STAFF_MAX = 50
# Phone numbers get reassigned, so an unanswered invitation stops working.
STAFF_INVITATION_TTL = timedelta(days=14)
