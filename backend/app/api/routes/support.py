"""Support tickets, and the lookups support needs to answer them."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.deps.platform_role import require_support
from app.api.routes.trust import _error
from app.api.schemas.support import (
    BusinessSearchResponse,
    MyPlatformRolesResponse,
    StaffOrderListResponse,
    StaffTicketListResponse,
    StaffTicketView,
    SupportAnswerRequest,
    SupportTicketListResponse,
    SupportTicketRequest,
    SupportTicketView,
    UserSearchRequest,
    UserSearchView,
)
from app.api.schemas.trust import TrustErrorResponse
from app.core.database import get_db
from app.db.models.support import SupportTicket
from app.domain.order_lifecycle import ConsumerOrderStatus
from app.domain.platform_roles import PlatformRole
from app.domain.support import SupportTicketStatus
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import as_utc, utc_now
from app.services.authorization.role_assignments import get_active_role_assignment
from app.services.platform_admin import support
from app.services.trust.reviews import TrustError

router = APIRouter(tags=["support"])
staff_router = APIRouter(prefix="/internal", tags=["support-staff"])

_NOT_FOUND = {404: {"model": TrustErrorResponse}}
_LIMIT = Query(default=20, ge=1, le=50)
_OFFSET = Query(default=0, ge=0, le=100_000)


def _fields(ticket: SupportTicket) -> dict:
    return {
        "ticket_id": ticket.id,
        "category": ticket.category,
        "text": ticket.text,
        "order_id": ticket.order_id,
        "status": ticket.status,
        "answer_text": ticket.answer_text,
        "answered_at": None if ticket.answered_at is None else as_utc(ticket.answered_at),
        "created_at": as_utc(ticket.created_at),
    }


@router.get("/me/platform-roles", response_model=MyPlatformRolesResponse)
def get_my_platform_roles(
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> MyPlatformRolesResponse:
    """Which staff screens to show. Every staff endpoint checks the role itself."""
    now = utc_now()
    return MyPlatformRolesResponse(
        roles=[
            role
            for role in PlatformRole
            if get_active_role_assignment(session, user_id=principal.user_id, role=role, now=now)
        ]
    )


@router.post(
    "/support/tickets",
    response_model=SupportTicketView,
    status_code=201,
    responses={**_NOT_FOUND, 429: {"model": TrustErrorResponse}},
)
def post_ticket(
    body: SupportTicketRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> SupportTicketView | JSONResponse:
    result = support.add_ticket(session, user_id=principal.user_id, request=body, now=utc_now())
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return SupportTicketView(**_fields(result))


@router.get("/support/tickets", response_model=SupportTicketListResponse)
def get_my_tickets(
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> SupportTicketListResponse:
    rows = support.my_tickets(session, user_id=principal.user_id, limit=limit, offset=offset)
    return SupportTicketListResponse(tickets=[SupportTicketView(**_fields(row)) for row in rows])


@staff_router.get("/support/tickets", response_model=StaffTicketListResponse)
def get_ticket_queue(
    status: SupportTicketStatus = SupportTicketStatus.OPEN,
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    _staff: AuthenticatedPrincipal = Depends(require_support),
    session: Session = Depends(get_db),
) -> StaffTicketListResponse:
    rows = support.ticket_queue(session, status=status, limit=limit, offset=offset)
    return StaffTicketListResponse(
        tickets=[StaffTicketView(**_fields(row), user_id=row.user_id) for row in rows]
    )


@staff_router.post(
    "/support/tickets/{ticket_id}/answer", response_model=StaffTicketView, responses=_NOT_FOUND
)
def post_ticket_answer(
    ticket_id: uuid.UUID,
    body: SupportAnswerRequest,
    staff: AuthenticatedPrincipal = Depends(require_support),
    session: Session = Depends(get_db),
) -> StaffTicketView | JSONResponse:
    result = support.answer_ticket(
        session, actor_user_id=staff.user_id, ticket_id=ticket_id, request=body, now=utc_now()
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return StaffTicketView(**_fields(result), user_id=result.user_id)


@staff_router.post("/users/search", response_model=UserSearchView, responses=_NOT_FOUND)
def post_user_search(
    body: UserSearchRequest,
    staff: AuthenticatedPrincipal = Depends(require_support),
    session: Session = Depends(get_db),
) -> UserSearchView | JSONResponse:
    result = support.find_user(
        session, actor_user_id=staff.user_id, request=body, now=utc_now()
    )
    if isinstance(result, TrustError):
        return _error(session, result)
    session.commit()
    return result


@staff_router.get("/businesses", response_model=BusinessSearchResponse)
def get_businesses(
    name: str = Query(min_length=2, max_length=128),
    limit: int = _LIMIT,
    _staff: AuthenticatedPrincipal = Depends(require_support),
    session: Session = Depends(get_db),
) -> BusinessSearchResponse:
    return BusinessSearchResponse(
        businesses=support.find_businesses(session, name=name.strip(), limit=limit)
    )


@staff_router.get("/orders", response_model=StaffOrderListResponse)
def get_orders(
    status: ConsumerOrderStatus | None = None,
    application_id: uuid.UUID | None = None,
    buyer_user_id: uuid.UUID | None = None,
    order_id: uuid.UUID | None = None,
    limit: int = _LIMIT,
    offset: int = _OFFSET,
    _staff: AuthenticatedPrincipal = Depends(require_support),
    session: Session = Depends(get_db),
) -> StaffOrderListResponse:
    """Read only: support changes no order and moves no money."""
    return StaffOrderListResponse(
        orders=support.list_orders(
            session,
            status=status,
            application_id=application_id,
            buyer_user_id=buyer_user_id,
            order_id=order_id,
            limit=limit,
            offset=offset,
        )
    )
