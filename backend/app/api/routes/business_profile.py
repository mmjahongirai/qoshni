"""Owner and staff endpoints for businesses, branches and opening hours."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.business_profile import (
    BranchCreateRequest,
    BranchHoursRequest,
    BranchListResponse,
    BranchUpdateRequest,
    BranchView,
    BusinessDetailView,
    BusinessProfileErrorResponse,
    MyBusinessesResponse,
)
from app.core.database import get_db
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.business_profile import service
from app.services.business_profile.service import BusinessProfileError

router = APIRouter(prefix="/business", tags=["business-profile"])

_ERRORS = {
    403: {"model": BusinessProfileErrorResponse},
    404: {"model": BusinessProfileErrorResponse},
    409: {"model": BusinessProfileErrorResponse},
    422: {"model": BusinessProfileErrorResponse},
}


def _error(session: Session, error: BusinessProfileError) -> JSONResponse:
    session.rollback()
    return JSONResponse(
        status_code=error.http_status,
        content=BusinessProfileErrorResponse(code=error.code.value, message=error.message).model_dump(),
    )


@router.get("/mine", response_model=MyBusinessesResponse)
def get_my_businesses(
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> MyBusinessesResponse:
    """Businesses the caller owns or works for, with the caller's role in each."""
    businesses = service.list_my_businesses(session, actor_user_id=principal.user_id)
    session.commit()
    return MyBusinessesResponse(businesses=businesses)


@router.get("/{business_id}", response_model=BusinessDetailView, responses=_ERRORS)
def get_business(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BusinessDetailView | JSONResponse:
    result = service.get_business(session, actor_user_id=principal.user_id, business_id=business_id)
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.get("/{business_id}/branches", response_model=BranchListResponse, responses=_ERRORS)
def get_branches(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BranchListResponse | JSONResponse:
    result = service.list_branches(session, actor_user_id=principal.user_id, business_id=business_id)
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return BranchListResponse(branches=result)


@router.post(
    "/{business_id}/branches",
    response_model=BranchView,
    status_code=201,
    responses=_ERRORS,
)
def post_branch(
    business_id: uuid.UUID,
    body: BranchCreateRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BranchView | JSONResponse:
    result = service.create_branch(
        session, actor_user_id=principal.user_id, business_id=business_id, request=body
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.patch(
    "/{business_id}/branches/{branch_id}",
    response_model=BranchView,
    responses=_ERRORS,
)
def patch_branch(
    business_id: uuid.UUID,
    branch_id: uuid.UUID,
    body: BranchUpdateRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BranchView | JSONResponse:
    result = service.update_branch(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        branch_id=branch_id,
        request=body,
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.put(
    "/{business_id}/branches/{branch_id}/hours",
    response_model=BranchView,
    responses=_ERRORS,
)
def put_branch_hours(
    business_id: uuid.UUID,
    branch_id: uuid.UUID,
    body: BranchHoursRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> BranchView | JSONResponse:
    """Replace the branch's weekly hours and exception days in one go."""
    result = service.replace_hours(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        branch_id=branch_id,
        request=body,
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result
