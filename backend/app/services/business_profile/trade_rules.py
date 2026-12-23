"""Minimum order, delivery fee and discounts, changed by the owner or a manager."""

from __future__ import annotations

import uuid
from datetime import datetime

from sqlalchemy import func, or_, select
from sqlalchemy.orm import Session

from app.api.schemas.trade_rules import (
    DeliverySettingsBody,
    DiscountCreateRequest,
    DiscountState,
    DiscountView,
    OrderRulesBody,
)
from app.db.models.business_profile import BusinessBranch
from app.db.models.consumer_catalog import ConsumerCatalogItem
from app.db.models.trade_rules import BusinessDeliverySettings, Discount
from app.domain.business_profile import BranchStatus
from app.domain.business_staff import BusinessPermission
from app.domain.consumer_catalog import ConsumerCatalogItemStatus
from app.domain.trade_rules import (
    BASIS_POINTS_PER_PERCENT,
    BUSINESS_DISCOUNTS_MAX,
    DeliveryMode,
    DiscountScope,
    DiscountStatus,
)
from app.services.auth.time_utils import as_utc, utc_now
from app.services.business_profile.service import (
    BusinessProfileError,
    BusinessProfileErrorCode,
    accessible_business,
    active_business,
)

_LIST_MAX = 100


def discount_state(discount: Discount, now: datetime) -> DiscountState:
    if discount.status != DiscountStatus.ACTIVE.value:
        return DiscountState.ENDED
    if discount.ends_at is not None and as_utc(discount.ends_at) <= now:
        return DiscountState.ENDED
    if as_utc(discount.starts_at) > now:
        return DiscountState.SCHEDULED
    return DiscountState.RUNNING


def _view(discount: Discount, title: str | None, now: datetime) -> DiscountView:
    return DiscountView(
        discount_id=discount.id,
        catalog_item_id=discount.catalog_item_id,
        catalog_item_title=title,
        percent=(
            None
            if discount.percent_bp is None
            else discount.percent_bp // BASIS_POINTS_PER_PERCENT
        ),
        amount_minor=discount.amount_minor,
        starts_at=as_utc(discount.starts_at),
        ends_at=None if discount.ends_at is None else as_utc(discount.ends_at),
        state=discount_state(discount, now),
    )


def get_order_rules(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> OrderRulesBody | BusinessProfileError:
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    return OrderRulesBody(min_order_minor=found[0].min_order_minor)


def replace_order_rules(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID, rules: OrderRulesBody
) -> OrderRulesBody | BusinessProfileError:
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    found[0].min_order_minor = rules.min_order_minor
    session.flush()
    return rules


def get_delivery_settings(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> DeliverySettingsBody | BusinessProfileError:
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    row = session.get(BusinessDeliverySettings, business_id)
    if row is None:
        return DeliverySettingsBody(mode=DeliveryMode.OFF)
    return DeliverySettingsBody(
        mode=DeliveryMode(row.mode),
        flat_fee_minor=row.flat_fee_minor,
        free_over_minor=row.free_over_minor,
        per_km_minor=row.per_km_minor,
        radius_m=row.radius_m,
    )


def replace_delivery_settings(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    settings: DeliverySettingsBody,
) -> DeliverySettingsBody | BusinessProfileError:
    # Locks the business, so two first saves cannot both insert a row.
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    if settings.per_km_minor is not None or settings.radius_m is not None:
        # A branch that is not on the map could never deliver.
        latitudes = session.scalars(
            select(BusinessBranch.latitude).where(
                BusinessBranch.business_id == business_id,
                BusinessBranch.status != BranchStatus.INACTIVE.value,
            )
        ).all()
        if not latitudes or None in latitudes:
            return BusinessProfileError(
                BusinessProfileErrorCode.BRANCH_LOCATION_REQUIRED,
                "Every branch needs a point on the map to deliver by distance.",
            )
    row = session.get(BusinessDeliverySettings, business_id)
    if row is None:
        row = BusinessDeliverySettings(business_id=business_id)
        session.add(row)
    row.mode = settings.mode.value
    row.flat_fee_minor = settings.flat_fee_minor
    row.free_over_minor = settings.free_over_minor
    row.per_km_minor = settings.per_km_minor
    row.radius_m = settings.radius_m
    session.flush()
    return settings


def list_discounts(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID
) -> list[DiscountView] | BusinessProfileError:
    """Newest first."""
    found = accessible_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    now = utc_now()
    rows = session.execute(
        select(Discount, ConsumerCatalogItem.title)
        .outerjoin(ConsumerCatalogItem, ConsumerCatalogItem.id == Discount.catalog_item_id)
        .where(Discount.business_id == business_id)
        .order_by(Discount.created_at.desc(), Discount.id)
        .limit(_LIST_MAX)
    ).all()
    return [_view(discount, title, now) for discount, title in rows]


def create_discount(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    request: DiscountCreateRequest,
) -> DiscountView | BusinessProfileError:
    # Locks the business, so the limit below holds for parallel requests.
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    business = found[0]
    now = utc_now()
    starts_at = now if request.starts_at is None else as_utc(request.starts_at)
    ends_at = None if request.ends_at is None else as_utc(request.ends_at)
    if ends_at is not None and (ends_at <= now or ends_at <= starts_at):
        return BusinessProfileError(
            BusinessProfileErrorCode.INVALID_DISCOUNT_DATES,
            "The discount must end after it starts, and in the future.",
        )
    title: str | None = None
    if request.catalog_item_id is not None:
        title = session.scalar(
            select(ConsumerCatalogItem.title).where(
                ConsumerCatalogItem.id == request.catalog_item_id,
                ConsumerCatalogItem.business_application_id == business.application_id,
                ConsumerCatalogItem.status != ConsumerCatalogItemStatus.ARCHIVED.value,
            )
        )
        if title is None:
            return BusinessProfileError(
                BusinessProfileErrorCode.CATALOG_ITEM_NOT_FOUND, "Catalog item not found."
            )
    live = session.scalar(
        select(func.count())
        .select_from(Discount)
        .where(
            Discount.business_id == business.id,
            Discount.status == DiscountStatus.ACTIVE.value,
            or_(Discount.ends_at.is_(None), Discount.ends_at > now),
        )
    )
    if (live or 0) >= BUSINESS_DISCOUNTS_MAX:
        return BusinessProfileError(
            BusinessProfileErrorCode.DISCOUNT_LIMIT_REACHED,
            f"A business can have at most {BUSINESS_DISCOUNTS_MAX} discounts at a time.",
        )
    scope = DiscountScope.ALL if request.catalog_item_id is None else DiscountScope.ITEM
    discount = Discount(
        business_id=business.id,
        scope=scope.value,
        catalog_item_id=request.catalog_item_id,
        percent_bp=(
            None if request.percent is None else request.percent * BASIS_POINTS_PER_PERCENT
        ),
        amount_minor=request.amount_minor,
        starts_at=starts_at,
        ends_at=ends_at,
        status=DiscountStatus.ACTIVE.value,
        created_at=now,
        updated_at=now,
    )
    session.add(discount)
    session.flush()
    return _view(discount, title, now)


def end_discount(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID, discount_id: uuid.UUID
) -> DiscountView | BusinessProfileError:
    """Stops a discount for good. Ending it twice changes nothing."""
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    row = session.execute(
        select(Discount, ConsumerCatalogItem.title)
        .outerjoin(ConsumerCatalogItem, ConsumerCatalogItem.id == Discount.catalog_item_id)
        .where(Discount.id == discount_id, Discount.business_id == business_id)
    ).one_or_none()
    if row is None:
        return BusinessProfileError(
            BusinessProfileErrorCode.DISCOUNT_NOT_FOUND, "Discount not found."
        )
    discount, title = row
    discount.status = DiscountStatus.ENDED.value
    session.flush()
    return _view(discount, title, utc_now())
