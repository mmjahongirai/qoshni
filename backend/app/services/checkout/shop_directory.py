"""The shops a buyer can order from: verified, with something to sell."""

from __future__ import annotations

import math
import uuid
from collections.abc import Sequence
from dataclasses import dataclass
from datetime import datetime
from decimal import ROUND_HALF_UP, Decimal

from sqlalchemy import ColumnElement, and_, case, exists, func, or_, select, true
from sqlalchemy.orm import Session, selectinload

from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import Business, BusinessBranch
from app.db.models.consumer_catalog import CatalogItemMedia, ConsumerCatalogItem
from app.db.models.trust import Review
from app.domain.business_onboarding import BusinessServiceCategory, VerificationStatus
from app.domain.business_profile import BranchStatus
from app.domain.checkout_limits import CHECKOUT_CURRENCY_UZS
from app.domain.consumer_catalog import ConsumerCatalogItemStatus
from app.domain.trust import ReviewStatus
from app.services.business_profile.serving_branch import BuyerBranches, buyer_branches_of
from app.services.search_discovery.spatial import haversine_meters

# Medicines need a licence we do not check yet, so pharmacies stay out of the shop.
UNAVAILABLE_CATEGORIES = frozenset({BusinessServiceCategory.PHARMACY.value})

SHOP_PAGE_MAX = 50
MATCHED_ITEMS_MAX = 3
# People type the Uzbek o‘ and g‘ with any of these, or with none.
_APOSTROPHES = "'`‘’ʻʼ"

_App = BusinessOnboardingApplication
_Item = ConsumerCatalogItem


@dataclass(frozen=True, slots=True)
class Shop:
    application: BusinessOnboardingApplication
    branches: BuyerBranches
    item_count: int
    cover: CatalogItemMedia | None
    matched_items: list[str]
    review_count: int
    average_rating: float | None
    # The nearest branch when a place was given, else the first one.
    branch: BusinessBranch | None
    distance_m: int | None


def is_open_to_buyers(application: BusinessOnboardingApplication | None) -> bool:
    return (
        application is not None
        and application.verification_status == VerificationStatus.VERIFIED.value
        and application.service_category not in UNAVAILABLE_CATEGORIES
    )


def shop_title(application: BusinessOnboardingApplication) -> str:
    title = application.trade_display_name or application.legal_business_name or ""
    return title.strip() or "Business"


def _plain(column: ColumnElement[str]) -> ColumnElement[str]:
    for mark in _APOSTROPHES:
        column = func.replace(column, mark, "")
    return func.lower(column)


def _plain_words(query: str) -> list[str]:
    for mark in _APOSTROPHES:
        query = query.replace(mark, "")
    return query.lower().split()


def _has_words(column: ColumnElement[str], words: list[str]) -> ColumnElement[bool]:
    return and_(true(), *(_plain(column).contains(word, autoescape=True) for word in words))


def _on_sale() -> ColumnElement[bool]:
    return and_(
        _Item.business_application_id == _App.id,
        _Item.status == ConsumerCatalogItemStatus.ACTIVE.value,
        _Item.currency_code == CHECKOUT_CURRENCY_UZS,
    )


def list_shops(
    session: Session,
    *,
    now: datetime,
    limit: int,
    offset: int = 0,
    category: BusinessServiceCategory | None = None,
    query: str = "",
    near: tuple[float, float] | None = None,
    application_ids: Sequence[uuid.UUID] | None = None,
) -> tuple[list[Shop], bool]:
    """One page of shops, and whether more follow."""
    found = select(_App).where(
        _App.verification_status == VerificationStatus.VERIFIED.value,
        or_(
            _App.service_category.is_(None),
            _App.service_category.not_in(UNAVAILABLE_CATEGORIES),
        ),
        exists().where(_on_sale()),
    )
    if category is not None:
        found = found.where(_App.service_category == category.value)
    if application_ids is not None:
        found = found.where(_App.id.in_(application_ids))

    title = func.coalesce(_App.trade_display_name, _App.legal_business_name, "")
    words = _plain_words(query)
    in_title = _has_words(title, words)
    in_item = _has_words(_Item.title, words)
    order: list[ColumnElement] = []
    if words:
        found = found.where(or_(in_title, exists().where(_on_sale(), in_item)))
        order.append(case((in_title, 0), else_=1))
    if near is not None:
        order.append(func.coalesce(_flat_distance(near), 1e9))
    found = found.order_by(*order, func.lower(title), _App.id).limit(limit + 1).offset(offset)
    applications = list(session.scalars(found))
    page = applications[:limit]
    if not page:
        return [], False

    ids = [row.id for row in page]
    branches = buyer_branches_of(session, application_ids=ids, now=now)
    counts = dict(
        session.execute(
            select(_Item.business_application_id, func.count())
            .join(_App, _on_sale())
            .where(_App.id.in_(ids))
            .group_by(_Item.business_application_id)
        ).all()
    )
    ratings = {
        row[0]: (row[1], row[2])
        for row in session.execute(
            select(Review.business_application_id, func.count(), func.sum(Review.rating))
            .where(
                Review.business_application_id.in_(ids),
                Review.status == ReviewStatus.PUBLISHED.value,
            )
            .group_by(Review.business_application_id)
        )
    }
    covers = _covers(session, ids)
    matches: dict[uuid.UUID, list[str]] = {}
    if words:
        for owner, name in session.execute(
            select(_Item.business_application_id, _Item.title)
            .join(_App, _on_sale())
            .where(_App.id.in_(ids), in_item)
            .order_by(_Item.title)
        ):
            names = matches.setdefault(owner, [])
            if len(names) < MATCHED_ITEMS_MAX:
                names.append(name)

    shops = []
    for row in page:
        count, stars = ratings.get(row.id, (0, 0))
        branch, distance = _nearest(branches[row.id], near)
        shops.append(
            Shop(
                application=row,
                branches=branches[row.id],
                item_count=counts.get(row.id, 0),
                cover=covers.get(row.id),
                matched_items=matches.get(row.id, []),
                review_count=count,
                average_rating=_average(count, stars),
                branch=branch,
                distance_m=distance,
            )
        )
    return shops, len(applications) > limit


def _average(count: int, stars: int) -> float | None:
    if not count:
        return None
    return float((Decimal(int(stars)) / count).quantize(Decimal("0.1"), rounding=ROUND_HALF_UP))


def _flat_distance(near: tuple[float, float]) -> ColumnElement:
    """Squared degrees to the shop's nearest branch: enough to sort one country."""
    latitude, longitude = near
    down = BusinessBranch.latitude - latitude
    across = (BusinessBranch.longitude - longitude) * math.cos(math.radians(latitude))
    return (
        select(func.min(down * down + across * across))
        .join(Business, Business.id == BusinessBranch.business_id)
        .where(
            Business.application_id == _App.id,
            BusinessBranch.status != BranchStatus.INACTIVE.value,
            BusinessBranch.latitude.is_not(None),
        )
        .scalar_subquery()
    )


def _nearest(
    branches: BuyerBranches, near: tuple[float, float] | None
) -> tuple[BusinessBranch | None, int | None]:
    shown = [option.branch for option in branches.branches]
    placed = [row for row in shown if row.latitude is not None and row.longitude is not None]
    if near is None or not placed:
        return (shown[0] if shown else None), None
    distances = [
        (
            haversine_meters(
                origin_latitude=near[0],
                origin_longitude=near[1],
                target_latitude=row.latitude,
                target_longitude=row.longitude,
            ),
            index,
        )
        for index, row in enumerate(placed)
    ]
    distance, index = min(distances)
    return placed[index], round(distance)


def _covers(session: Session, ids: Sequence[uuid.UUID]) -> dict[uuid.UUID, CatalogItemMedia]:
    """The first photo of each shop's oldest item that has one."""
    first = (
        select(
            _Item.id,
            func.row_number()
            .over(
                partition_by=_Item.business_application_id,
                order_by=(_Item.created_at, _Item.id),
            )
            .label("place"),
        )
        .join(_App, _on_sale())
        .where(_App.id.in_(ids), _Item.images.any())
        .subquery()
    )
    rows = session.scalars(
        select(_Item)
        .join(first, first.c.id == _Item.id)
        .where(first.c.place == 1)
        .options(selectinload(_Item.images))
    )
    return {row.business_application_id: row.images[0] for row in rows}
