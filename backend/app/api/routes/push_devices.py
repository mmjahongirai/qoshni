"""Register and forget the caller's push notification device tokens."""

from __future__ import annotations

from fastapi import APIRouter, Depends, Response
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.core.database import get_db
from app.domain.push_devices import PUSH_TOKEN_MAX_LENGTH, PushPlatform
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.notifications.push_devices import (
    register_push_token,
    unregister_push_token,
)

router = APIRouter(prefix="/me/push-devices", tags=["push-devices"])


class PushDeviceRegistration(BaseModel):
    model_config = ConfigDict(extra="forbid")

    token: str = Field(min_length=1, max_length=PUSH_TOKEN_MAX_LENGTH, pattern=r"^\S+$")
    platform: PushPlatform


class PushDeviceRemoval(BaseModel):
    model_config = ConfigDict(extra="forbid")

    token: str = Field(min_length=1, max_length=PUSH_TOKEN_MAX_LENGTH, pattern=r"^\S+$")


@router.put("", status_code=204, response_class=Response)
def put_push_device(
    body: PushDeviceRegistration,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> Response:
    """Receive pushes on this device. Safe to call on every app start."""
    register_push_token(
        session,
        user_id=principal.user_id,
        token=body.token,
        platform=body.platform,
    )
    session.commit()
    return Response(status_code=204)


@router.post("/removal", status_code=204, response_class=Response)
def post_push_device_removal(
    body: PushDeviceRemoval,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> Response:
    """Stop pushes to this device, e.g. before signing out.

    The token travels in the body, not the URL, so it stays out of access logs.
    """
    unregister_push_token(session, user_id=principal.user_id, token=body.token)
    session.commit()
    return Response(status_code=204)
