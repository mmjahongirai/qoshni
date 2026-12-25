"""Service health endpoint."""

import logging

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse
from pydantic import BaseModel
from sqlalchemy import text

from app.core.config import Settings, get_settings
from app.core.database import get_engine

logger = logging.getLogger(__name__)


router = APIRouter(tags=["health"])


class HealthResponse(BaseModel):
    """Public health response without operational secrets."""

    status: str
    service: str
    version: str


@router.get("/health", response_model=HealthResponse)
def get_health(settings: Settings = Depends(get_settings)) -> HealthResponse:
    """Report whether the API process is available."""

    return HealthResponse(
        status="ok",
        service=settings.service_name,
        version=settings.app_version,
    )


@router.get("/health/ready")
def get_readiness(settings: Settings = Depends(get_settings)) -> JSONResponse:
    """For uptime checks: 503 unless the database answers too.

    Not for the platform's own health check: restarting the API cannot repair the database.
    """
    ready = False
    try:
        engine = get_engine(settings=settings)
        if engine is not None:
            with engine.connect() as connection:
                connection.execute(text("SELECT 1"))
            ready = True
    except Exception as error:
        logger.error("readiness check failed: %s", type(error).__name__)
    return JSONResponse(
        status_code=200 if ready else 503,
        content={"status": "ok" if ready else "unavailable", "release": settings.release[:7]},
    )
