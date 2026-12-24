"""A buyer reviews an order they received, once; the shop may answer.

The caller commits a success and rolls back an error.
"""

from __future__ import annotations

import uuid
from collections.abc import Iterable
from dataclasses import dataclass
from datetime import datetime
from decimal import ROUND_HALF_UP, Decimal

from sqlalchemy import func, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.schemas.trust import (
    BusinessReviewView,
    ReviewReplyRequest,
    ReviewRequest,
    ReviewSummary,
    ReviewView,
)
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.trust import Review
from app.domain.business_staff import BusinessPermission
from app.domain.notifications import NotificationKind
from app.domain.order_lifecycle import ConsumerOrderFulfillmentStatus, ConsumerOrderStatus
from app.domain.trust import ReviewStatus
from app.services.auth.time_utils import as_utc
from app.services.business_profile.access import application_access
from app.services.business_profile.service import (
    BusinessProfileError,
    accessible_business,
    active_business,
)
from app.services.notifications.order_notifications import notify_business_team, notify_buyer
from app.services.search_discovery.stable_ids import (
    application_id_from_stable_id,
    stable_id_for_application,
)


@dataclass(frozen=True, slots=True)
class TrustError:
    http_status: int
    code: str
    message: str


ORDER_NOT_FOUND = TrustError(404, "not_found", "Order not found.")
ORDER_NOT_RECEIVED = TrustError(
    409, "order_not_received", "Only an order that was handed over can be reviewed."
)
ALREADY_REVIEWED = TrustError(409, "already_reviewed", "This order already has a review.")
OWN_BUSINESS = TrustError(409, "own_business", "You cannot review your own business.")
REVIEW_NOT_FOUND = TrustError(404, "review_not_found", "Review not found.")


def _moment(value: datetime | None) -> datetime | None:
    return None if value is None else as_utc(value)


def _fields(review: Review) -> dict:
    return {
        "review_id": review.id,
        "rating": review.rating,
        "text": review.text,
        "created_at": as_utc(review.created_at),
        "reply_text": review.reply_text,
        "replied_at": _moment(review.replied_at),
    }


def review_view(review: Review) -> ReviewView:
    return ReviewView(**_fields(review))


def business_review_view(review: Review) -> BusinessReviewView:
    return BusinessReviewView(
        **_fields(review), order_id=review.order_id, status=ReviewStatus(review.status)
    )


def is_received(status: str, fulfillment_status: str) -> bool:
    return (
        status == ConsumerOrderStatus.ACCEPTED.value
        and fulfillment_status == ConsumerOrderFulfillmentStatus.FULFILLED.value
    )


def ratings_by_order(session: Session, order_ids: Iterable[uuid.UUID]) -> dict[uuid.UUID, int]:
    ids = list(order_ids)
    if not ids:
        return {}
    rows = session.execute(
        select(Review.order_id, Review.rating).where(Review.order_id.in_(ids))
    ).all()
    return {order_id: rating for order_id, rating in rows}


def add_review(
    session: Session,
    *,
    buyer_user_id: uuid.UUID,
    order_id: uuid.UUID,
    request: ReviewRequest,
    now: datetime,
) -> Review | TrustError:
    order = session.get(ConsumerOrder, order_id)
    if order is None or order.buyer_user_id != buyer_user_id:
        return ORDER_NOT_FOUND
    shops = {item.business_stable_id for item in order.items}
    application_id = application_id_from_stable_id(shops.pop()) if len(shops) == 1 else None
    if application_id is None or not is_received(order.status, order.fulfillment_status):
        return ORDER_NOT_RECEIVED
    if application_access(session, user_id=buyer_user_id, application_id=application_id):
        return OWN_BUSINESS
    review = Review(
        order_id=order.id,
        author_user_id=buyer_user_id,
        business_application_id=application_id,
        rating=request.rating,
        text=request.text,
        status=ReviewStatus.PUBLISHED.value,
        created_at=now,
    )
    try:
        with session.begin_nested():
            session.add(review)
            session.flush()
    except IntegrityError:
        return ALREADY_REVIEWED
    notify_business_team(
        session,
        kind=NotificationKind.REVIEW_RECEIVED,
        order_id=order.id,
        business_stable_ids=[stable_id_for_application(application_id)],
        total_minor=order.total_minor,
        currency_code=order.currency_code,
        branch_id=order.branch_id,
    )
    session.flush()
    return review


def review_summary(session: Session, application_id: uuid.UUID) -> ReviewSummary:
    """Counts published reviews only."""
    count, total = session.execute(
        select(func.count(), func.sum(Review.rating)).where(
            Review.business_application_id == application_id,
            Review.status == ReviewStatus.PUBLISHED.value,
        )
    ).one()
    average = None
    if count:
        exact = Decimal(int(total)) / count
        average = float(exact.quantize(Decimal("0.1"), rounding=ROUND_HALF_UP))
    return ReviewSummary(count=count, average=average)


def list_reviews(
    session: Session,
    application_id: uuid.UUID,
    *,
    limit: int,
    offset: int,
    include_hidden: bool = False,
) -> list[Review]:
    query = select(Review).where(Review.business_application_id == application_id)
    if not include_hidden:
        query = query.where(Review.status == ReviewStatus.PUBLISHED.value)
    return list(
        session.scalars(
            query.order_by(Review.created_at.desc(), Review.id).limit(limit).offset(offset)
        )
    )


def reviews_of_my_business(
    session: Session, *, actor_user_id: uuid.UUID, business_id: uuid.UUID, limit: int, offset: int
) -> tuple[ReviewSummary, list[Review]] | BusinessProfileError:
    found = accessible_business(session, actor_user_id=actor_user_id, business_id=business_id)
    if isinstance(found, BusinessProfileError):
        return found
    application_id = found[0].application_id
    return (
        review_summary(session, application_id),
        list_reviews(session, application_id, limit=limit, offset=offset, include_hidden=True),
    )


def reply_to_review(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    business_id: uuid.UUID,
    review_id: uuid.UUID,
    request: ReviewReplyRequest,
    now: datetime,
) -> Review | TrustError | BusinessProfileError:
    """Answer a review, or change the answer. Owners and managers only."""
    found = active_business(
        session,
        actor_user_id=actor_user_id,
        business_id=business_id,
        permission=BusinessPermission.CATALOG,
    )
    if isinstance(found, BusinessProfileError):
        return found
    review = session.get(Review, review_id, with_for_update=True)
    if review is None or review.business_application_id != found[0].application_id:
        return REVIEW_NOT_FOUND
    review.reply_text = request.text
    review.replied_at = now
    review.replied_by_user_id = actor_user_id
    order = session.get(ConsumerOrder, review.order_id)
    notify_buyer(
        session,
        kind=NotificationKind.REVIEW_REPLIED,
        buyer_user_id=review.author_user_id,
        order_id=order.id,
        business_stable_ids=[stable_id_for_application(review.business_application_id)],
        total_minor=order.total_minor,
        currency_code=order.currency_code,
    )
    session.flush()
    return review
