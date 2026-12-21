"""Business profile, branches and opening hours (architecture section 08).

A business exists once its onboarding application is verified. Everything an
owner changes here is operational data (branches, hours); the verified legal
and trade names stay on the onboarding application.
"""

from __future__ import annotations

from enum import StrEnum

from app.domain.business_onboarding import VerificationStatus


class BusinessStatus(StrEnum):
    """Whether the owner may run the business right now."""

    ACTIVE = "active"
    SUSPENDED = "suspended"


class BranchStatus(StrEnum):
    """``temporarily_closed`` keeps the branch listed but takes no orders."""

    ACTIVE = "active"
    TEMPORARILY_CLOSED = "temporarily_closed"
    INACTIVE = "inactive"


def business_status_for(verification_status: str) -> BusinessStatus:
    """Only a verified application gives an active business."""
    if verification_status == VerificationStatus.VERIFIED.value:
        return BusinessStatus.ACTIVE
    return BusinessStatus.SUSPENDED


# Applications in these states own a business row (suspended ones read-only).
BUSINESS_VISIBLE_VERIFICATION_STATUSES: tuple[str, ...] = (
    VerificationStatus.VERIFIED.value,
    VerificationStatus.SUSPENDED.value,
)

# Uzbekistan uses UTC+5 all year; every branch uses this zone for now.
DEFAULT_BRANCH_TIMEZONE = "Asia/Tashkent"
DEFAULT_BRANCH_UTC_OFFSET_HOURS = 5

BUSINESS_BRANCHES_MAX = 20
BRANCH_HOUR_EXCEPTIONS_MAX = 60
# How far ahead an exception day may be set.
BRANCH_HOUR_EXCEPTION_HORIZON_DAYS = 366

BRANCH_NAME_MAX_LENGTH = 80
BRANCH_CITY_MAX_LENGTH = 64
BRANCH_ADDRESS_MAX_LENGTH = 256
BRANCH_LANDMARK_MAX_LENGTH = 128
BRANCH_PHONE_MAX_LENGTH = 16
BRANCH_HOUR_NOTE_MAX_LENGTH = 140
BUSINESS_DISPLAY_NAME_MAX_LENGTH = 128

# +998 and nine digits once spaces, dashes and brackets are removed.
BRANCH_PHONE_PATTERN = r"^\+998\d{9}$"
HOUR_MINUTE_PATTERN = r"^([01]\d|2[0-3]):[0-5]\d$"
