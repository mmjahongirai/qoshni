"""Idempotent pre-launch demo catalog: sample businesses, offerings and stock.

Mirrors the Flutter sample businesses (``MockBusinessId``) and offerings
(``MockCatalogItemId``) so the consumer app can be pointed at real backend
data. Every business title starts with "Namuna" (sample) so it is never
mistaken for a real merchant.

IDs are deterministic (UUIDv5), so running the seed again updates the same
rows instead of creating duplicates. Existing stock balances are never
overwritten: only missing balances are opened.
"""

from __future__ import annotations

import uuid
from dataclasses import dataclass
from datetime import UTC, datetime

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models.branch_coordinates import BusinessOnboardingBranchCoordinate
from app.db.models.business_onboarding import (
    BusinessOnboardingApplication,
    BusinessOnboardingAuditEvent,
)
from app.db.models.consumer_catalog import ConsumerCatalogInventory, ConsumerCatalogItem
from app.db.models.identity import User
from app.domain.branch_coordinates import (
    BranchCoordinateSource,
    BranchCoordinateVerificationStatus,
)
from app.domain.business_onboarding import (
    BusinessServiceCategory,
    OnboardingAuditActorRole,
    OnboardingAuditEventType,
    VerificationStatus,
)
from app.domain.consumer_catalog import (
    CATALOG_INITIAL_PRICING_REVISION,
    ConsumerCatalogItemStatus,
    ConsumerCatalogOfferingKind,
)
from app.domain.identity import AccountStatus
from app.services.checkout.catalog_inventory_admin import InventoryAdminError, open_owner_inventory
from app.services.profile.provisioning import ensure_user_profile_resources
from app.services.search_discovery.projector import project_application, seed_category_rows
from app.services.search_discovery.stable_ids import stable_id_for_application

DEMO_NAMESPACE = uuid.UUID("6f1c2a52-3c1e-4d43-9a0e-7d4c1b9a5e10")
DEFAULT_DEMO_OWNER_PHONE = "+998900000002"
DEFAULT_OPENING_STOCK = 100
_SEED_SOURCE = "demo_catalog_seed"

# Tashkent city centre; each business sits a few hundred metres apart.
_BASE_LATITUDE = 41.3111
_BASE_LONGITUDE = 69.2797


@dataclass(frozen=True, slots=True)
class DemoOffering:
    stable_id: str
    title: str
    kind: ConsumerCatalogOfferingKind
    unit_price_minor: int


@dataclass(frozen=True, slots=True)
class DemoBusiness:
    key: str
    title: str
    category: BusinessServiceCategory
    offerings: tuple[DemoOffering, ...]


_P = ConsumerCatalogOfferingKind.PRODUCT
_S = ConsumerCatalogOfferingKind.SERVICE

DEMO_BUSINESSES: tuple[DemoBusiness, ...] = (
    DemoBusiness(
        "baraka-market",
        "Namuna — Baraka Market",
        BusinessServiceCategory.GROCERIES,
        (
            DemoOffering("baraka-fresh-bread", "Namuna — qishloq noni", _P, 8_000),
            DemoOffering("baraka-daily-basket", "Namuna — kundalik savat", _P, 45_000),
        ),
    ),
    DemoBusiness(
        "samarkand-cafe",
        "Namuna — Samarkand Cafe",
        BusinessServiceCategory.RESTAURANTS,
        (
            DemoOffering("samarkand-plov", "Namuna — uy palovi", _P, 38_000),
            DemoOffering("samarkand-green-tea", "Namuna — yashil choy", _P, 12_000),
        ),
    ),
    DemoBusiness(
        "shifo-plus",
        "Namuna — Shifo Plus",
        BusinessServiceCategory.PHARMACY,
        (
            DemoOffering("shifo-vitamin-c", "Namuna — C vitamini", _P, 65_000),
            DemoOffering("shifo-first-aid-kit", "Namuna — dori qutisi", _P, 89_000),
        ),
    ),
    DemoBusiness(
        "sample-tech-corner",
        "Namuna — Texnika do'koni",
        BusinessServiceCategory.SHOPS,
        (
            DemoOffering("tech-usb-hub", "Namuna — USB hub", _P, 120_000),
            DemoOffering("tech-phone-case", "Namuna — telefon g'ilofi", _P, 75_000),
        ),
    ),
    DemoBusiness(
        "sample-style-shop",
        "Namuna — Kiyim do'koni",
        BusinessServiceCategory.SHOPS,
        (DemoOffering("style-cotton-tee", "Namuna — paxta futbolka", _P, 99_000),),
    ),
    DemoBusiness(
        "sample-pipe-fix",
        "Namuna — Santexnika",
        BusinessServiceCategory.MASTERS,
        (
            DemoOffering("pipe-leak-visit", "Namuna — oqish tekshiruvi", _S, 150_000),
            DemoOffering("pipe-tap-install", "Namuna — kran o'rnatish", _S, 95_000),
        ),
    ),
    DemoBusiness(
        "sample-electric-help",
        "Namuna — Elektrik xizmati",
        BusinessServiceCategory.MASTERS,
        (DemoOffering("electric-socket-check", "Namuna — rozetka tekshiruvi", _S, 80_000),),
    ),
    DemoBusiness(
        "sample-apartment-hub",
        "Namuna — Uy-joy ijarasi",
        BusinessServiceCategory.RENT,
        (DemoOffering("rent-studio-night", "Namuna — studiya (1 tun)", _S, 320_000),),
    ),
    DemoBusiness(
        "sample-car-rent",
        "Namuna — Avto ijarasi",
        BusinessServiceCategory.RENT,
        (DemoOffering("rent-sedan-day", "Namuna — sedan (1 kun)", _S, 450_000),),
    ),
)


def demo_application_id(business_key: str) -> uuid.UUID:
    return uuid.uuid5(DEMO_NAMESPACE, f"business:{business_key}")


def demo_business_stable_id(business_key: str) -> str:
    return stable_id_for_application(demo_application_id(business_key))


@dataclass(frozen=True, slots=True)
class DemoSeedReport:
    owner_user_id: uuid.UUID
    businesses_created: int
    businesses_updated: int
    offerings_created: int
    offerings_updated: int
    stock_opened: int

    def to_public_dict(self) -> dict[str, object]:
        return {
            "owner_user_id": str(self.owner_user_id),
            "businesses_created": self.businesses_created,
            "businesses_updated": self.businesses_updated,
            "offerings_created": self.offerings_created,
            "offerings_updated": self.offerings_updated,
            "stock_opened": self.stock_opened,
            "businesses": {b.key: demo_business_stable_id(b.key) for b in DEMO_BUSINESSES},
        }


def _ensure_owner(session: Session, phone_e164: str, now: datetime) -> User:
    user = session.scalar(select(User).where(User.phone_e164 == phone_e164))
    if user is None:
        user = User(
            phone_e164=phone_e164,
            status=AccountStatus.ACTIVE.value,
            phone_verified_at=now,
        )
        session.add(user)
        session.flush()
    ensure_user_profile_resources(session, user.id)
    return user


def _ensure_application(
    session: Session,
    business: DemoBusiness,
    owner: User,
    now: datetime,
) -> tuple[BusinessOnboardingApplication, bool]:
    application_id = demo_application_id(business.key)
    application = session.get(BusinessOnboardingApplication, application_id)
    created = application is None
    if application is None:
        application = BusinessOnboardingApplication(
            id=application_id,
            owner_user_id=owner.id,
            submitted_at=now,
            reviewed_at=now,
        )
        session.add(application)
    previous_status = None if created else application.verification_status
    application.owner_user_id = owner.id
    application.legal_business_name = business.title
    application.trade_display_name = business.title
    application.service_category = business.category.value
    application.verification_status = VerificationStatus.VERIFIED.value
    application.rejection_reason_code = None
    application.submitted_at = application.submitted_at or now
    application.reviewed_at = application.reviewed_at or now
    session.flush()
    if created or previous_status != VerificationStatus.VERIFIED.value:
        session.add(
            BusinessOnboardingAuditEvent(
                application_id=application.id,
                event_type=OnboardingAuditEventType.STATUS_CHANGED.value,
                from_status=previous_status,
                to_status=VerificationStatus.VERIFIED.value,
                actor_role=OnboardingAuditActorRole.SYSTEM.value,
                details={"source": _SEED_SOURCE},
            )
        )
    return application, created


def _ensure_coordinates(
    session: Session,
    application: BusinessOnboardingApplication,
    index: int,
    now: datetime,
) -> None:
    latitude = round(_BASE_LATITUDE + 0.003 * (index % 3), 6)
    longitude = round(_BASE_LONGITUDE + 0.004 * (index // 3), 6)
    coordinate = session.get(BusinessOnboardingBranchCoordinate, application.id)
    if coordinate is None:
        coordinate = BusinessOnboardingBranchCoordinate(
            application_id=application.id,
            revision=1,
            coordinate_source=BranchCoordinateSource.OWNER_CONFIRMED_PIN.value,
        )
        session.add(coordinate)
    elif coordinate.latitude != latitude or coordinate.longitude != longitude:
        coordinate.revision = coordinate.revision + 1
    coordinate.latitude = latitude
    coordinate.longitude = longitude
    coordinate.verification_status = BranchCoordinateVerificationStatus.VERIFIED.value
    coordinate.verified_revision = coordinate.revision
    coordinate.verified_at = now
    session.flush()


def _ensure_offering(
    session: Session,
    application: BusinessOnboardingApplication,
    offering: DemoOffering,
) -> tuple[ConsumerCatalogItem, bool]:
    item = session.scalar(
        select(ConsumerCatalogItem).where(
            ConsumerCatalogItem.business_application_id == application.id,
            ConsumerCatalogItem.catalog_item_stable_id == offering.stable_id,
        )
    )
    if item is None:
        item = ConsumerCatalogItem(
            business_application_id=application.id,
            catalog_item_stable_id=offering.stable_id,
            offering_kind=offering.kind.value,
            title=offering.title,
            unit_price_minor=offering.unit_price_minor,
            pricing_revision=CATALOG_INITIAL_PRICING_REVISION,
            status=ConsumerCatalogItemStatus.ACTIVE.value,
        )
        session.add(item)
        session.flush()
        return item, True
    if item.unit_price_minor != offering.unit_price_minor:
        item.unit_price_minor = offering.unit_price_minor
        item.pricing_revision = item.pricing_revision + 1
    item.offering_kind = offering.kind.value
    item.title = offering.title
    item.status = ConsumerCatalogItemStatus.ACTIVE.value
    session.flush()
    return item, False


def seed_demo_catalog(
    session: Session,
    *,
    owner_phone_e164: str = DEFAULT_DEMO_OWNER_PHONE,
    opening_stock: int = DEFAULT_OPENING_STOCK,
    now: datetime | None = None,
) -> DemoSeedReport:
    """Create or refresh the demo catalog. The caller commits."""

    now = now or datetime.now(UTC)
    owner = _ensure_owner(session, owner_phone_e164, now)
    counts = {"bc": 0, "bu": 0, "oc": 0, "ou": 0, "stock": 0}

    for index, business in enumerate(DEMO_BUSINESSES):
        application, created = _ensure_application(session, business, owner, now)
        counts["bc" if created else "bu"] += 1
        _ensure_coordinates(session, application, index, now)
        for offering in business.offerings:
            item, item_created = _ensure_offering(session, application, offering)
            counts["oc" if item_created else "ou"] += 1
            if session.get(ConsumerCatalogInventory, item.id) is None:
                opened = open_owner_inventory(
                    session,
                    owner_user_id=owner.id,
                    business_application_id=application.id,
                    catalog_item_id=item.id,
                    quantity_on_hand=opening_stock,
                    reason="Demo catalog opening stock",
                )
                if isinstance(opened, InventoryAdminError):
                    raise RuntimeError(f"Could not open demo stock: {opened.code.value}")
                counts["stock"] += 1
        project_application(session, application, bump_generation=True)

    seed_category_rows(session)
    session.flush()
    return DemoSeedReport(
        owner_user_id=owner.id,
        businesses_created=counts["bc"],
        businesses_updated=counts["bu"],
        offerings_created=counts["oc"],
        offerings_updated=counts["ou"],
        stock_opened=counts["stock"],
    )
