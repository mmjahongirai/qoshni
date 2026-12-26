"""Only a user with an active grant of the named platform role passes."""

from __future__ import annotations

from collections.abc import Callable

from fastapi import Depends
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.models.identity import User
from app.domain.identity import AccountStatus
from app.domain.platform_roles import PlatformRole
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.authorization.errors import SECOND_FACTOR_REQUIRED, AuthorizationDenied
from app.services.authorization.role_assignments import get_active_role_assignment
from app.services.platform_admin.second_factor import is_verified


def check_second_factor(
    db: Session, settings: Settings, principal: AuthenticatedPrincipal
) -> None:
    if settings.staff_second_factor_required and not is_verified(
        db, principal.session_id, utc_now()
    ):
        raise AuthorizationDenied(SECOND_FACTOR_REQUIRED)


def require_any_role(
    db: Session = Depends(get_db),
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> AuthenticatedPrincipal:
    """For the second step itself, so it does not ask for that step."""
    now = utc_now()
    if not any(
        get_active_role_assignment(db, user_id=principal.user_id, role=role, now=now)
        for role in PlatformRole
    ):
        raise AuthorizationDenied()
    return principal


def _require(role: PlatformRole) -> Callable[..., AuthenticatedPrincipal]:
    def dependency(
        db: Session = Depends(get_db),
        principal: AuthenticatedPrincipal = Depends(get_current_principal),
        settings: Settings = Depends(get_settings),
    ) -> AuthenticatedPrincipal:
        user = db.get(User, principal.user_id)
        if user is None or user.status != AccountStatus.ACTIVE.value:
            raise AuthorizationDenied()
        grant = get_active_role_assignment(
            db, user_id=principal.user_id, role=role, now=utc_now()
        )
        if grant is None:
            raise AuthorizationDenied()
        check_second_factor(db, settings, principal)
        return principal

    return dependency


require_moderator = _require(PlatformRole.MODERATOR)
require_support = _require(PlatformRole.SUPPORT)
