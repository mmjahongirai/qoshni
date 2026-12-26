"""Agreement to the terms and the privacy policy.

``QOSHNI_LEGAL_VERSION`` names the version people must agree to. The app asks
only when it carries that same version, so nobody agrees to a text they were
not shown. While the setting is empty nobody is asked.
"""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse
from pydantic import BaseModel, ConfigDict
from sqlalchemy import select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.trust import TrustErrorResponse
from app.core.config import get_settings
from app.core.database import get_db
from app.db.models.legal import UserConsent
from app.domain.legal import ConsentDocument
from app.domain.profile import SupportedLocale
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now

router = APIRouter(prefix="/me/consents", tags=["me"])


class ConsentStatusView(BaseModel):
    # Null while nobody is asked.
    required_version: str | None
    accepted: bool


class ConsentRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    version: str
    language: SupportedLocale


def _missing(session: Session, user_id: uuid.UUID, version: str) -> list[ConsentDocument]:
    accepted = set(
        session.scalars(
            select(UserConsent.document).where(
                UserConsent.user_id == user_id, UserConsent.version == version
            )
        )
    )
    return [document for document in ConsentDocument if document.value not in accepted]


@router.get("", response_model=ConsentStatusView)
def get_my_consents(
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> ConsentStatusView:
    version = get_settings().legal_version
    return ConsentStatusView(
        required_version=version or None,
        accepted=bool(version) and not _missing(session, principal.user_id, version),
    )


@router.post("", response_model=ConsentStatusView, responses={409: {"model": TrustErrorResponse}})
def post_my_consents(
    body: ConsentRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> ConsentStatusView | JSONResponse:
    """Records both documents. Agreeing again keeps the first date."""
    version = get_settings().legal_version
    if not version or body.version != version:
        return JSONResponse(
            status_code=409,
            content=TrustErrorResponse(
                code="legal_version_changed", message="These are not the current texts."
            ).model_dump(),
        )
    now = utc_now()
    session.add_all(
        UserConsent(
            user_id=principal.user_id,
            document=document.value,
            version=version,
            language=body.language.value,
            accepted_at=now,
        )
        for document in _missing(session, principal.user_id, version)
    )
    try:
        session.commit()
    except IntegrityError:
        session.rollback()
        if _missing(session, principal.user_id, version):
            raise
        # The same tap arrived twice.
    return ConsentStatusView(required_version=version, accepted=True)
