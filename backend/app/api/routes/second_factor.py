"""Staff connect an authenticator app and confirm each sign-in with its code."""

from __future__ import annotations

from fastapi import APIRouter, Depends, Response
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.deps.platform_role import require_any_role
from app.api.schemas.second_factor import (
    SecondFactorCodeRequest,
    SecondFactorSetupResponse,
    SecondFactorStatusResponse,
)
from app.api.schemas.trust import TrustErrorResponse
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.platform_admin import second_factor
from app.services.trust.reviews import TrustError

router = APIRouter(prefix="/me/second-factor", tags=["staff-sign-in"])

_CONFLICT = {409: {"model": TrustErrorResponse}}


def _refusal(error: TrustError) -> JSONResponse:
    return JSONResponse(
        status_code=error.http_status,
        content=TrustErrorResponse(code=error.code, message=error.message).model_dump(),
    )


@router.get("", response_model=SecondFactorStatusResponse)
def get_status(
    staff: AuthenticatedPrincipal = Depends(require_any_role),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> SecondFactorStatusResponse:
    return SecondFactorStatusResponse(
        required=settings.staff_second_factor_required,
        connected=second_factor.is_connected(session, staff.user_id),
        verified=second_factor.is_verified(session, staff.session_id, utc_now()),
    )


@router.post("/setup", response_model=SecondFactorSetupResponse, responses=_CONFLICT)
def post_setup(
    response: Response,
    staff: AuthenticatedPrincipal = Depends(require_any_role),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> SecondFactorSetupResponse | JSONResponse:
    result = second_factor.set_up(session, settings, user_id=staff.user_id)
    if isinstance(result, TrustError):
        session.rollback()
        return _refusal(result)
    session.commit()
    response.headers["Cache-Control"] = "no-store"
    key, uri = result
    return SecondFactorSetupResponse(key=key, otpauth_uri=uri)


@router.post(
    "/verify",
    response_model=SecondFactorStatusResponse,
    responses={**_CONFLICT, 400: {"model": TrustErrorResponse}, 429: {"model": TrustErrorResponse}},
)
def post_verify(
    body: SecondFactorCodeRequest,
    staff: AuthenticatedPrincipal = Depends(require_any_role),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> SecondFactorStatusResponse | JSONResponse:
    error = second_factor.verify(
        session,
        settings,
        user_id=staff.user_id,
        session_id=staff.session_id,
        code=body.code,
        now=utc_now(),
    )
    session.commit()
    if error is not None:
        return _refusal(error)
    return SecondFactorStatusResponse(
        required=settings.staff_second_factor_required, connected=True, verified=True
    )
