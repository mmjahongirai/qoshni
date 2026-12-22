"""Owner endpoints for staff, and the invited person's own invitations."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, Response
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.business_profile import BusinessProfileErrorResponse
from app.api.schemas.business_staff import (
    InvitationListResponse,
    StaffInviteRequest,
    StaffListResponse,
    StaffUpdateRequest,
    StaffView,
)
from app.core.database import get_db
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.business_profile import staff_service
from app.services.business_profile.service import BusinessProfileError

router = APIRouter(prefix="/business/{business_id}/staff", tags=["business-staff"])
invitations_router = APIRouter(prefix="/me/business-invitations", tags=["business-staff"])

_ERRORS = {
    status: {"model": BusinessProfileErrorResponse} for status in (403, 404, 409)
}


def _error(session: Session, error: BusinessProfileError) -> JSONResponse:
    session.rollback()
    return JSONResponse(
        status_code=error.http_status,
        content=BusinessProfileErrorResponse(code=error.code.value, message=error.message).model_dump(),
    )


@router.get("", response_model=StaffListResponse, responses=_ERRORS)
def get_staff(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> StaffListResponse | JSONResponse:
    result = staff_service.list_staff(
        session, actor_user_id=principal.user_id, business_id=business_id
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    return StaffListResponse(staff=result)


@router.post("", response_model=StaffView, status_code=201, responses=_ERRORS)
def post_staff(
    business_id: uuid.UUID,
    body: StaffInviteRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> StaffView | JSONResponse:
    """Invite a phone number. Inviting it again renews the invitation."""
    result = staff_service.invite_staff(
        session, actor_user_id=principal.user_id, business_id=business_id, request=body
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.patch("/{staff_id}", response_model=StaffView, responses=_ERRORS)
def patch_staff(
    business_id: uuid.UUID,
    staff_id: uuid.UUID,
    body: StaffUpdateRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> StaffView | JSONResponse:
    result = staff_service.update_staff(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        staff_id=staff_id,
        request=body,
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.delete("/{staff_id}", status_code=204, response_class=Response, responses=_ERRORS)
def delete_staff(
    business_id: uuid.UUID,
    staff_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> Response:
    error = staff_service.remove_staff(
        session, actor_user_id=principal.user_id, business_id=business_id, staff_id=staff_id
    )
    if error is not None:
        return _error(session, error)
    session.commit()
    return Response(status_code=204)


@invitations_router.get("", response_model=InvitationListResponse)
def get_invitations(
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> InvitationListResponse:
    """Open invitations for the phone number the caller signed in with."""
    return InvitationListResponse(
        invitations=staff_service.list_invitations(session, user_id=principal.user_id)
    )


def _answer(
    session: Session, *, user_id: uuid.UUID, invitation_id: uuid.UUID, accept: bool
) -> Response:
    error = staff_service.answer_invitation(
        session, user_id=user_id, invitation_id=invitation_id, accept=accept
    )
    if error is not None:
        return _error(session, error)
    session.commit()
    return Response(status_code=204)


@invitations_router.post(
    "/{invitation_id}/acceptance", status_code=204, response_class=Response, responses=_ERRORS
)
def post_accept_invitation(
    invitation_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> Response:
    return _answer(session, user_id=principal.user_id, invitation_id=invitation_id, accept=True)


@invitations_router.post(
    "/{invitation_id}/decline", status_code=204, response_class=Response, responses=_ERRORS
)
def post_decline_invitation(
    invitation_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> Response:
    return _answer(session, user_id=principal.user_id, invitation_id=invitation_id, accept=False)
