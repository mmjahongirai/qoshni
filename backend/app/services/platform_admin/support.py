"""Tickets, and what support may look up to answer them.

The caller commits a success and rolls back an error.
"""

from __future__ import annotations

import uuid
from datetime import datetime, timedelta

from sqlalchemy import exists, func, or_, select
from sqlalchemy.orm import Session, selectinload

from app.api.schemas.support import (
    BusinessSearchView,
    StaffOrderLineView,
    StaffOrderView,
    SupportAnswerRequest,
    SupportTicketRequest,
    UserSearchRequest,
    UserSearchView,
)
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.consumer_orders import ConsumerOrder, ConsumerOrderItem
from app.db.models.identity import User
from app.db.models.notifications import UserNotification
from app.db.models.profile import UserProfile
from app.db.models.support import SupportTicket
from app.domain.notifications import NotificationKind
from app.domain.order_lifecycle import ConsumerOrderStatus
from app.domain.support import TICKETS_PER_DAY_MAX, SupportTicketStatus
from app.domain.trust import AdminAction, AdminReason
from app.services.auth.time_utils import as_utc
from app.services.platform_admin.audit import record_admin_action
from app.services.search_discovery.stable_ids import (
    application_id_from_stable_id,
    stable_id_for_application,
)
from app.services.trust.reviews import ORDER_NOT_FOUND, TrustError

TOO_MANY_TICKETS = TrustError(429, "too_many_tickets", "Too many questions today.")
TICKET_NOT_FOUND = TrustError(404, "ticket_not_found", "Ticket not found.")
USER_NOT_FOUND = TrustError(404, "user_not_found", "No account has this phone number.")


def add_ticket(
    session: Session, *, user_id: uuid.UUID, request: SupportTicketRequest, now: datetime
) -> SupportTicket | TrustError:
    if request.order_id is not None:
        order = session.get(ConsumerOrder, request.order_id)
        if order is None or order.buyer_user_id != user_id:
            return ORDER_NOT_FOUND
    recent = session.scalar(
        select(func.count())
        .select_from(SupportTicket)
        .where(SupportTicket.user_id == user_id, SupportTicket.created_at > now - timedelta(days=1))
    )
    if recent >= TICKETS_PER_DAY_MAX:
        return TOO_MANY_TICKETS
    ticket = SupportTicket(
        user_id=user_id,
        order_id=request.order_id,
        category=request.category.value,
        text=request.text,
        status=SupportTicketStatus.OPEN.value,
        created_at=now,
    )
    session.add(ticket)
    session.flush()
    return ticket


def my_tickets(session: Session, *, user_id: uuid.UUID, limit: int, offset: int):
    return session.scalars(
        select(SupportTicket)
        .where(SupportTicket.user_id == user_id)
        .order_by(SupportTicket.created_at.desc(), SupportTicket.id)
        .limit(limit)
        .offset(offset)
    ).all()


def ticket_queue(session: Session, *, status: SupportTicketStatus, limit: int, offset: int):
    """Open tickets oldest first, so none waits forever; answered ones newest first."""
    waiting = status == SupportTicketStatus.OPEN
    order = SupportTicket.created_at if waiting else SupportTicket.answered_at.desc()
    return session.scalars(
        select(SupportTicket)
        .where(SupportTicket.status == status.value)
        .order_by(order, SupportTicket.id)
        .limit(limit)
        .offset(offset)
    ).all()


def answer_ticket(
    session: Session,
    *,
    actor_user_id: uuid.UUID,
    ticket_id: uuid.UUID,
    request: SupportAnswerRequest,
    now: datetime,
) -> SupportTicket | TrustError:
    """Answer a ticket, or correct the answer. The person is told once."""
    ticket = session.get(SupportTicket, ticket_id, with_for_update=True)
    if ticket is None:
        return TICKET_NOT_FOUND
    before = ticket.status
    ticket.status = SupportTicketStatus.ANSWERED.value
    ticket.answer_text = request.text
    ticket.answered_at = now
    ticket.answered_by_user_id = actor_user_id
    record_admin_action(
        session,
        actor_user_id=actor_user_id,
        action=AdminAction.TICKET_ANSWERED,
        target_kind="support_ticket",
        target_id=ticket.id,
        reason=AdminReason.SUPPORT_REQUEST,
        before={"status": before},
        after={"status": ticket.status},
        now=now,
    )
    if before == SupportTicketStatus.OPEN.value:
        session.add(
            UserNotification(
                recipient_user_id=ticket.user_id,
                kind=NotificationKind.SUPPORT_ANSWERED.value,
                dedupe_key=f"{NotificationKind.SUPPORT_ANSWERED.value}:{ticket.id}",
                order_id=ticket.order_id,
            )
        )
    session.flush()
    return ticket


def find_user(
    session: Session, *, actor_user_id: uuid.UUID, request: UserSearchRequest, now: datetime
) -> UserSearchView | TrustError:
    """Only a whole phone number finds someone, and each look is recorded."""
    user = session.scalar(select(User).where(User.phone_e164 == request.phone))
    if user is None:
        return USER_NOT_FOUND
    record_admin_action(
        session,
        actor_user_id=actor_user_id,
        action=AdminAction.USER_LOOKED_UP,
        target_kind="user",
        target_id=user.id,
        reason=request.reason_code,
        now=now,
    )
    session.flush()
    owned = session.scalars(
        select(BusinessOnboardingApplication)
        .where(BusinessOnboardingApplication.owner_user_id == user.id)
        .order_by(BusinessOnboardingApplication.created_at)
    )
    return UserSearchView(
        user_id=user.id,
        phone=user.phone_e164,
        display_name=session.scalar(
            select(UserProfile.display_name).where(UserProfile.user_id == user.id)
        ),
        status=user.status,
        created_at=as_utc(user.created_at),
        order_count=session.scalar(
            select(func.count())
            .select_from(ConsumerOrder)
            .where(ConsumerOrder.buyer_user_id == user.id)
        ),
        businesses=[business_view(row) for row in owned],
    )


def business_view(application: BusinessOnboardingApplication) -> BusinessSearchView:
    return BusinessSearchView(
        application_id=application.id,
        title=application.trade_display_name or application.legal_business_name,
        verification_status=application.verification_status,
    )


def find_businesses(session: Session, *, name: str, limit: int) -> list[BusinessSearchView]:
    wanted = name.lower()
    rows = session.scalars(
        select(BusinessOnboardingApplication)
        .where(
            or_(
                func.lower(BusinessOnboardingApplication.trade_display_name).contains(
                    wanted, autoescape=True
                ),
                func.lower(BusinessOnboardingApplication.legal_business_name).contains(
                    wanted, autoescape=True
                ),
            )
        )
        .order_by(BusinessOnboardingApplication.created_at.desc(), BusinessOnboardingApplication.id)
        .limit(limit)
    )
    return [business_view(row) for row in rows]


def list_orders(
    session: Session,
    *,
    status: ConsumerOrderStatus | None,
    application_id: uuid.UUID | None,
    buyer_user_id: uuid.UUID | None,
    order_id: uuid.UUID | None,
    limit: int,
    offset: int,
) -> list[StaffOrderView]:
    """Orders newest first, without the buyer's address or phone."""
    query = select(ConsumerOrder).options(selectinload(ConsumerOrder.items))
    if status is not None:
        query = query.where(ConsumerOrder.status == status.value)
    if buyer_user_id is not None:
        query = query.where(ConsumerOrder.buyer_user_id == buyer_user_id)
    if order_id is not None:
        query = query.where(ConsumerOrder.id == order_id)
    if application_id is not None:
        query = query.where(
            exists().where(
                ConsumerOrderItem.order_id == ConsumerOrder.id,
                ConsumerOrderItem.business_stable_id == stable_id_for_application(application_id),
            )
        )
    orders = session.scalars(
        query.order_by(ConsumerOrder.created_at.desc(), ConsumerOrder.id)
        .limit(limit)
        .offset(offset)
    ).all()
    shops = {
        order.id: application_id_from_stable_id(order.items[0].business_stable_id)
        for order in orders
        if order.items
    }
    titles = {
        row.id: row.trade_display_name or row.legal_business_name
        for row in session.scalars(
            select(BusinessOnboardingApplication).where(
                BusinessOnboardingApplication.id.in_(set(shops.values()) - {None})
            )
        )
    }
    return [
        StaffOrderView(
            order_id=order.id,
            buyer_user_id=order.buyer_user_id,
            business_title=titles.get(shops.get(order.id)),
            status=order.status,
            payment_status=order.payment_status,
            payment_method=order.payment_method,
            fulfillment_status=order.fulfillment_status,
            fulfillment_type=order.fulfillment_type,
            total_minor=order.total_minor,
            currency_code=order.currency_code,
            created_at=as_utc(order.created_at),
            lines=[
                StaffOrderLineView(title=item.title_snapshot, quantity=item.quantity)
                for item in order.items
            ],
        )
        for order in orders
    ]
