"""Only a user with an active ``moderator`` grant passes."""

from __future__ import annotations

from fastapi import Depends
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.core.database import get_db
from app.db.models.identity import User
from app.domain.identity import AccountStatus
from app.domain.platform_roles import PlatformRole
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.authorization.errors import AuthorizationDenied
from app.services.authorization.role_assignments import get_active_role_assignment


def require_moderator(
    db: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> AuthenticatedPrincipal:
    user = db.get(User, principal.user_id)
    if user is None or user.status != AccountStatus.ACTIVE.value:
        raise AuthorizationDenied()
    grant = get_active_role_assignment(
        db, user_id=principal.user_id, role=PlatformRole.MODERATOR, now=utc_now()
    )
    if grant is None:
        raise AuthorizationDenied()
    return principal
