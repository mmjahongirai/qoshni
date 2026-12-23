"""Discount, delivery fee and minimum order for a set of priced lines."""

from __future__ import annotations

import math
import uuid
from collections import defaultdict
from collections.abc import Iterable
from dataclasses import dataclass
from datetime import datetime
from typing import Protocol

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models.business_profile import Business, BusinessBranch
from app.db.models.consumer_catalog import ConsumerCatalogItem
from app.db.models.trade_rules import BusinessDeliverySettings, Discount
from app.db.models.saved_places import UserSavedPlace
from app.domain.business_profile import BranchStatus
from app.domain.checkout_fulfillment import CheckoutFulfillmentType, DeliveryProblem
from app.domain.trade_rules import (
    DeliveryMode,
    DiscountableLine,
    DiscountRule,
    DiscountStatus,
    delivery_fee,
    order_discount,
)
from app.services.auth.time_utils import as_utc
from app.services.search_discovery.spatial import haversine_meters
from app.services.search_discovery.stable_ids import application_id_from_stable_id


class PricedLine(Protocol):
    @property
    def business_stable_id(self) -> str: ...

    @property
    def catalog_item_stable_id(self) -> str: ...

    @property
    def unit_price_minor(self) -> int: ...

    @property
    def quantity(self) -> int: ...


@dataclass(frozen=True, slots=True)
class OrderCharges:
    discount_minor: int = 0
    delivery_fee_minor: int = 0
    # The largest minimum among the businesses in the cart.
    minimum_order_minor: int | None = None
    meets_minimum: bool = True
    # Set when the order was to be brought to the buyer and cannot be.
    delivery_problem: DeliveryProblem | None = None
    # From the serving branch in a straight line; null when it did not matter.
    delivery_distance_m: int | None = None

    @property
    def delivery_available(self) -> bool:
        return self.delivery_problem is None


def _distance_from_branch(
    session: Session,
    business_id: uuid.UUID,
    branch_id: uuid.UUID | None,
    place: UserSavedPlace,
) -> int | DeliveryProblem:
    branches = session.scalars(
        select(BusinessBranch).where(
            BusinessBranch.business_id == business_id,
            BusinessBranch.status != BranchStatus.INACTIVE.value,
        )
    ).all()
    if branch_id is not None:
        branches = [branch for branch in branches if branch.id == branch_id]
    if len(branches) > 1:
        return DeliveryProblem.BRANCH_REQUIRED
    if not branches or branches[0].latitude is None or branches[0].longitude is None:
        return DeliveryProblem.DELIVERY_UNAVAILABLE
    return math.ceil(
        haversine_meters(
            origin_latitude=branches[0].latitude,
            origin_longitude=branches[0].longitude,
            target_latitude=place.latitude,
            target_longitude=place.longitude,
        )
    )


def _delivery(
    session: Session,
    business_id: uuid.UUID,
    subtotal: int,
    place: UserSavedPlace | None,
    branch_id: uuid.UUID | None,
) -> tuple[int, int | None] | DeliveryProblem:
    """The fee and the distance it was counted from."""
    settings = session.get(BusinessDeliverySettings, business_id)
    if settings is None or settings.mode == DeliveryMode.OFF.value:
        return DeliveryProblem.DELIVERY_UNAVAILABLE
    if place is None:
        return DeliveryProblem.ADDRESS_REQUIRED
    distance: int | None = None
    if settings.per_km_minor is not None or settings.radius_m is not None:
        found = _distance_from_branch(session, business_id, branch_id, place)
        if isinstance(found, DeliveryProblem):
            return found
        distance = found
        if settings.radius_m is not None and distance > settings.radius_m:
            return DeliveryProblem.OUT_OF_DELIVERY_AREA
    fee = delivery_fee(
        subtotal,
        flat_fee_minor=settings.flat_fee_minor or 0,
        free_over_minor=settings.free_over_minor,
        per_km_minor=settings.per_km_minor,
        distance_m=distance,
    )
    return fee, distance


def order_charges(
    session: Session,
    lines: Iterable[PricedLine],
    *,
    now: datetime,
    fulfillment_type: CheckoutFulfillmentType,
    place: UserSavedPlace | None = None,
    branch_id: uuid.UUID | None = None,
) -> OrderCharges:
    """The minimum and free delivery are compared with the price before the discount.

    ``place`` is the buyer's address and ``branch_id`` the branch they chose.
    """
    wants_delivery = fulfillment_type == CheckoutFulfillmentType.DELIVERY
    by_business: dict[str, list[PricedLine]] = defaultdict(list)
    for line in lines:
        by_business[line.business_stable_id].append(line)

    discount = 0
    fee = 0
    distance: int | None = None
    problem: DeliveryProblem | None = None
    if fulfillment_type.needs_address and not wants_delivery and place is None:
        problem = DeliveryProblem.ADDRESS_REQUIRED
    minimum: int | None = None
    meets_minimum = True
    for stable_id, own_lines in by_business.items():
        application_id = application_id_from_stable_id(stable_id)
        business = (
            None
            if application_id is None
            else session.execute(
                select(Business.id, Business.min_order_minor).where(
                    Business.application_id == application_id
                )
            ).one_or_none()
        )
        if business is None:
            if wants_delivery:
                problem = problem or DeliveryProblem.DELIVERY_UNAVAILABLE
            continue
        subtotal = sum(line.unit_price_minor * line.quantity for line in own_lines)
        if wants_delivery:
            delivery = _delivery(session, business.id, subtotal, place, branch_id)
            if isinstance(delivery, DeliveryProblem):
                problem = problem or delivery
            else:
                fee += delivery[0]
                distance = delivery[1]
        rows = session.execute(
            select(Discount, ConsumerCatalogItem.catalog_item_stable_id)
            .outerjoin(ConsumerCatalogItem, ConsumerCatalogItem.id == Discount.catalog_item_id)
            .where(
                Discount.business_id == business.id,
                Discount.status == DiscountStatus.ACTIVE.value,
            )
        ).all()
        rules = [
            DiscountRule(
                catalog_item_stable_id=item_stable_id,
                percent_bp=row.percent_bp,
                amount_minor=row.amount_minor,
            )
            for row, item_stable_id in rows
            if as_utc(row.starts_at) <= now and (row.ends_at is None or now < as_utc(row.ends_at))
        ]
        discount += order_discount(
            [
                DiscountableLine(line.catalog_item_stable_id, line.unit_price_minor, line.quantity)
                for line in own_lines
            ],
            rules,
        )
        if business.min_order_minor is not None:
            minimum = max(minimum or 0, business.min_order_minor)
            meets_minimum = meets_minimum and subtotal >= business.min_order_minor
    return OrderCharges(
        discount_minor=discount,
        delivery_fee_minor=fee if problem is None else 0,
        minimum_order_minor=minimum,
        meets_minimum=meets_minimum,
        delivery_problem=problem,
        delivery_distance_m=distance if problem is None else None,
    )
