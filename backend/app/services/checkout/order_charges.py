"""Discount, delivery fee and minimum order for a set of priced lines."""

from __future__ import annotations

from collections import defaultdict
from collections.abc import Iterable
from dataclasses import dataclass
from datetime import datetime
from typing import Protocol

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models.business_profile import Business
from app.db.models.consumer_catalog import ConsumerCatalogItem
from app.db.models.trade_rules import BusinessDeliverySettings, Discount
from app.domain.checkout_fulfillment import CheckoutFulfillmentType
from app.domain.trade_rules import (
    DeliveryMode,
    DiscountableLine,
    DiscountRule,
    DiscountStatus,
    delivery_fee,
    order_discount,
)
from app.services.auth.time_utils import as_utc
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
    # False when delivery was asked for and a business in the cart does not deliver.
    delivery_available: bool = True


def order_charges(
    session: Session,
    lines: Iterable[PricedLine],
    *,
    now: datetime,
    fulfillment_type: CheckoutFulfillmentType,
) -> OrderCharges:
    """The minimum and free delivery are compared with the price before the discount."""
    wants_delivery = fulfillment_type == CheckoutFulfillmentType.DELIVERY
    by_business: dict[str, list[PricedLine]] = defaultdict(list)
    for line in lines:
        by_business[line.business_stable_id].append(line)

    discount = 0
    fee = 0
    delivers = True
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
            delivers = delivers and not wants_delivery
            continue
        subtotal = sum(line.unit_price_minor * line.quantity for line in own_lines)
        if wants_delivery:
            settings = session.execute(
                select(
                    BusinessDeliverySettings.flat_fee_minor,
                    BusinessDeliverySettings.free_over_minor,
                ).where(
                    BusinessDeliverySettings.business_id == business.id,
                    BusinessDeliverySettings.mode == DeliveryMode.FLAT.value,
                )
            ).one_or_none()
            if settings is None:
                delivers = False
            else:
                fee += delivery_fee(
                    subtotal,
                    flat_fee_minor=settings.flat_fee_minor,
                    free_over_minor=settings.free_over_minor,
                )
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
        delivery_fee_minor=fee if delivers else 0,
        minimum_order_minor=minimum,
        meets_minimum=meets_minimum,
        delivery_available=delivers,
    )
