"""FastAPI application entry point."""

from contextlib import asynccontextmanager

from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware

from app.api.auth_responses import auth_error_response
from app.api.authorization_responses import authorization_error_response
from app.api.deps.access import AuthenticationRequired
from app.services.authorization.errors import AuthorizationDenied
from app.api.router import api_router
from app.api.routes.health import router as health_router
from app.core.config import get_settings
from app.core.database import dispose_engine, get_session_factory
from app.core.error_reports import finish_error_reports, start_error_reports
from app.core.rate_limit import RateLimitMiddleware
from app.core.request_log import RequestLogMiddleware
from app.services.notifications.fcm import FcmSender
from app.services.notifications.push_dispatch import PushDispatcher


@asynccontextmanager
async def lifespan(_: FastAPI):
    """Application lifespan hooks."""

    account = get_settings().push_account
    factory = get_session_factory() if account else None
    pushes = PushDispatcher(factory, FcmSender(account)) if account and factory else None
    yield
    if pushes:
        pushes.close()
    dispose_engine()
    finish_error_reports()


def create_app() -> FastAPI:
    """Create and configure the QO'SHNI backend application."""

    settings = get_settings()
    start_error_reports(settings)
    # Interactive API docs and the OpenAPI schema are not served in production.
    expose_docs = settings.environment != "production"
    application = FastAPI(
        title=settings.app_name,
        version=settings.app_version,
        lifespan=lifespan,
        docs_url="/docs" if expose_docs else None,
        redoc_url="/redoc" if expose_docs else None,
        openapi_url="/openapi.json" if expose_docs else None,
    )

    @application.exception_handler(AuthenticationRequired)
    async def authentication_required_handler(
        _request: Request,
        exc: AuthenticationRequired,
    ):
        return auth_error_response(exc.error)

    @application.exception_handler(AuthorizationDenied)
    async def authorization_denied_handler(
        _request: Request,
        exc: AuthorizationDenied,
    ):
        return authorization_error_response(exc.error)

    # The last one added runs first: CORS must wrap the other two, or a browser
    # sees their 429 and 500 answers as a network failure.
    if settings.environment != "development":
        application.add_middleware(RateLimitMiddleware, settings=settings)
    application.add_middleware(RequestLogMiddleware, slow_ms=settings.slow_request_ms)
    if settings.cors_origins or settings.cors_allowed_origin_regex:
        # Bearer-token auth only: no cookies, so credentials stay disabled.
        application.add_middleware(
            CORSMiddleware,
            allow_origins=settings.cors_origins,
            allow_origin_regex=settings.cors_allowed_origin_regex,
            allow_credentials=False,
            allow_methods=["GET", "POST", "PUT", "PATCH", "DELETE"],
            allow_headers=[
                "Authorization",
                "Content-Type",
                "Idempotency-Key",
                "X-Correlation-ID",
            ],
            expose_headers=["Retry-After", "X-Request-ID"],
            max_age=600,
        )

    application.include_router(health_router)
    application.include_router(api_router, prefix=settings.api_v1_prefix)
    return application


app = create_app()
