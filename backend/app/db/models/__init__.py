"""Import ORM models so they register on Base.metadata for autogenerate."""

from app.db.models.branch_coordinates import BusinessOnboardingBranchCoordinate
from app.db.models.business_onboarding import (
    BusinessOnboardingApplication,
    BusinessOnboardingAuditEvent,
    BusinessOnboardingDocument,
)
from app.db.models.notifications import UserNotification
from app.db.models.push_devices import PushDeviceToken
from app.db.models.business_staff import BusinessStaff, BusinessStaffBranch
from app.db.models.business_profile import (
    BranchHourException,
    BranchOpeningHours,
    Business,
    BusinessBranch,
)
from app.db.models.identity import AuthAuditEvent, AuthSession, OtpChallenge, User
from app.db.models.platform_roles import UserPlatformRoleAssignment
from app.db.models.profile import UserPreferences, UserProfile
from app.db.models.legal import UserConsent
from app.db.models.saved_places import UserSavedPlace
from app.db.models.consumer_catalog import (
    CatalogCategory,
    CatalogItemMedia,
    ConsumerCatalogInventory,
    ConsumerCatalogInventoryEvent,
    ConsumerCatalogItem,
    InventoryMaintenanceRun,
)
from app.db.models.consumer_orders import (
    CheckoutQuote,
    CheckoutQuoteLine,
    ConsumerOrder,
    ConsumerOrderItem,
    ConsumerOrderStatusEvent,
    InventoryReservation,
    OrderIdempotencyRecord,
)
from app.db.models.search_discovery import (
    SearchIndexMetadata,
    SearchIndexProjectionReceipt,
    SearchIndexRecord,
)
from app.db.models.trade_rules import BusinessDeliverySettings, Discount
from app.db.models.wallet import LedgerEntry, LedgerTransaction, Wallet
from app.db.models.payment import Payment, PaymentIdempotencyRecord, WalletHold
from app.db.models.provider_payment import ProviderPayment
from app.db.models.support import SupportTicket
from app.db.models.staff_second_factor import StaffSecondFactor
from app.db.models.trust import AdminAuditEvent, Report, Review

__all__ = [
    "AuthAuditEvent",
    "AuthSession",
    "BusinessOnboardingBranchCoordinate",
    "BusinessOnboardingApplication",
    "BusinessOnboardingAuditEvent",
    "BusinessOnboardingDocument",
    "OtpChallenge",
    "UserNotification",
    "PushDeviceToken",
    "Business",
    "BusinessBranch",
    "BusinessStaff",
    "BusinessStaffBranch",
    "BranchOpeningHours",
    "BranchHourException",
    "User",
    "UserConsent",
    "UserPlatformRoleAssignment",
    "UserPreferences",
    "UserProfile",
    "SearchIndexMetadata",
    "SearchIndexProjectionReceipt",
    "SearchIndexRecord",
    "UserSavedPlace",
    "BusinessDeliverySettings",
    "CatalogCategory",
    "CatalogItemMedia",
    "Discount",
    "ConsumerCatalogInventory",
    "ConsumerCatalogInventoryEvent",
    "ConsumerCatalogItem",
    "InventoryMaintenanceRun",
    "CheckoutQuote",
    "CheckoutQuoteLine",
    "ConsumerOrder",
    "ConsumerOrderItem",
    "ConsumerOrderStatusEvent",
    "InventoryReservation",
    "OrderIdempotencyRecord",
    "LedgerEntry",
    "LedgerTransaction",
    "Wallet",
    "Payment",
    "PaymentIdempotencyRecord",
    "ProviderPayment",
    "AdminAuditEvent",
    "Report",
    "Review",
    "StaffSecondFactor",
    "SupportTicket",
    "WalletHold",
]
