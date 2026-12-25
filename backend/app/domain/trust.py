"""Reviews, reports and the moderators who look after them."""

from __future__ import annotations

from enum import StrEnum

REVIEW_TEXT_MAX_LENGTH = 1000
REVIEW_LIST_MAX = 50
REPORTS_PER_DAY_MAX = 20


class ReviewStatus(StrEnum):
    PUBLISHED = "published"
    HIDDEN = "hidden"


class ReportTargetKind(StrEnum):
    REVIEW = "review"
    BUSINESS = "business"


class ReportReason(StrEnum):
    """Why someone reported something, and why a moderator acted."""

    SPAM = "spam"
    ABUSE = "abuse"
    FALSE_INFORMATION = "false_information"
    PROHIBITED_GOODS = "prohibited_goods"
    FRAUD = "fraud"
    PERSONAL_DATA = "personal_data"
    OTHER = "other"


class AdminReason(StrEnum):
    """Why a staff member acted: a report reason, or someone asked for help."""

    SPAM = "spam"
    ABUSE = "abuse"
    FALSE_INFORMATION = "false_information"
    PROHIBITED_GOODS = "prohibited_goods"
    FRAUD = "fraud"
    PERSONAL_DATA = "personal_data"
    OTHER = "other"
    SUPPORT_REQUEST = "support_request"


class ReportStatus(StrEnum):
    OPEN = "open"
    RESOLVED = "resolved"
    DISMISSED = "dismissed"


class AdminAction(StrEnum):
    REVIEW_HIDDEN = "review_hidden"
    REVIEW_RESTORED = "review_restored"
    REPORT_RESOLVED = "report_resolved"
    REPORT_DISMISSED = "report_dismissed"
    TICKET_ANSWERED = "ticket_answered"
    USER_LOOKED_UP = "user_looked_up"
