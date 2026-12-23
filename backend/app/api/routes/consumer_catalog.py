"""Consumer read access to a verified business's active offerings."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse, Response
from sqlalchemy import select
from sqlalchemy.orm import Session, selectinload

from app.api.catalog_image_views import catalog_image_views
from app.api.deps.access import get_current_principal
from app.api.deps.object_storage import get_product_image_storage
from app.api.schemas.consumer_catalog import (
    BuyerBranchListResponse,
    BuyerBranchView,
    CatalogCategoryListResponse,
    CatalogCategoryView,
    CatalogTopCategoryView,
    ConsumerCatalogErrorResponse,
    ConsumerCatalogItemView,
    ConsumerCatalogResponse,
)
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.consumer_catalog import (
    CatalogCategory,
    CatalogItemMedia,
    ConsumerCatalogInventory,
    ConsumerCatalogItem,
)
from app.domain.business_onboarding import VerificationStatus
from app.domain.checkout_limits import CHECKOUT_CURRENCY_UZS
from app.domain.consumer_catalog import PRODUCT_IMAGE_SIZES, ConsumerCatalogItemStatus
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.business_profile.serving_branch import buyer_branches
from app.services.checkout.catalog_media import media_storage_key
from app.services.object_storage.errors import StorageError, StorageObjectNotFoundError
from app.services.object_storage.port import StoragePort
from app.services.search_discovery.stable_ids import application_id_from_stable_id

router = APIRouter(prefix="/catalog", tags=["consumer-catalog"])


def _error(status_code: int, code: str, message: str) -> JSONResponse:
    return JSONResponse(
        status_code=status_code,
        content=ConsumerCatalogErrorResponse(code=code, message=message).model_dump(),
    )


def _verified_application(
    session: Session, business_stable_id: str
) -> BusinessOnboardingApplication | None:
    application_id = application_id_from_stable_id(business_stable_id)
    if application_id is None:
        return None
    application = session.get(BusinessOnboardingApplication, application_id)
    if application is None or application.verification_status != VerificationStatus.VERIFIED.value:
        return None
    return application


@router.get("/categories", response_model=CatalogCategoryListResponse)
def list_categories(session: Session = Depends(get_db)) -> CatalogCategoryListResponse:
    """The platform's categories; the same for everyone, signed in or not."""
    rows = session.scalars(
        select(CatalogCategory).order_by(CatalogCategory.sort_order, CatalogCategory.slug)
    ).all()

    def fields(row: CatalogCategory) -> dict:
        return {
            "category_id": row.id,
            "slug": row.slug,
            "name_uz": row.name_uz,
            "name_ru": row.name_ru,
            "name_en": row.name_en,
        }

    return CatalogCategoryListResponse(
        categories=[
            CatalogTopCategoryView(
                **fields(top),
                children=[
                    CatalogCategoryView(**fields(row)) for row in rows if row.parent_id == top.id
                ],
            )
            for top in rows
            if top.parent_id is None
        ]
    )


@router.get(
    "/media/{media_id}/{size}",
    response_class=Response,
    responses={200: {"content": {"image/jpeg": {}}}, 404: {"model": ConsumerCatalogErrorResponse}},
)
def get_product_image(
    media_id: uuid.UUID,
    size: int,
    session: Session = Depends(get_db),
    storage: StoragePort = Depends(get_product_image_storage),
) -> Response:
    """Open to everyone: an image element cannot send a sign-in header."""
    known = size in PRODUCT_IMAGE_SIZES and session.get(CatalogItemMedia, media_id) is not None
    # Do not hold a database connection while the file is on its way.
    session.close()
    if not known:
        return _error(404, "image_not_found", "Photo not found.")
    try:
        content = storage.read(media_storage_key(media_id, size))
    except StorageObjectNotFoundError:
        return _error(404, "image_not_found", "Photo not found.")
    except StorageError:
        return _error(503, "image_storage_unavailable", "The photo could not be read.")
    return Response(
        content,
        media_type="image/jpeg",
        headers={
            # A photo never changes: a new one gets a new address.
            "Cache-Control": "public, max-age=31536000, immutable",
            "X-Content-Type-Options": "nosniff",
        },
    )


@router.get(
    "/businesses/{business_stable_id}/items",
    response_model=ConsumerCatalogResponse,
    responses={404: {"model": ConsumerCatalogErrorResponse}, 503: {"model": ConsumerCatalogErrorResponse}},
)
def list_business_offerings(
    business_stable_id: str,
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
    _principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> ConsumerCatalogResponse | JSONResponse:
    if not settings.consumer_catalog_enabled:
        return _error(503, "authoritative_catalog_unavailable", "The catalog is not available yet.")

    application = _verified_application(session, business_stable_id)
    if application is None:
        return _error(404, "business_not_found", "Business not found.")

    rows = session.execute(
        select(ConsumerCatalogItem, ConsumerCatalogInventory)
        .options(selectinload(ConsumerCatalogItem.images))
        .outerjoin(
            ConsumerCatalogInventory,
            ConsumerCatalogInventory.catalog_item_id == ConsumerCatalogItem.id,
        )
        .where(
            ConsumerCatalogItem.business_application_id == application.id,
            ConsumerCatalogItem.status == ConsumerCatalogItemStatus.ACTIVE.value,
            ConsumerCatalogItem.currency_code == CHECKOUT_CURRENCY_UZS,
        )
        .order_by(ConsumerCatalogItem.created_at.asc(), ConsumerCatalogItem.catalog_item_stable_id.asc())
    ).all()

    title = (application.trade_display_name or application.legal_business_name or "").strip() or "Business"
    return ConsumerCatalogResponse(
        business_stable_id=business_stable_id,
        business_title=title,
        service_category=application.service_category,
        items=[
            ConsumerCatalogItemView(
                catalog_item_stable_id=item.catalog_item_stable_id,
                offering_kind=item.offering_kind,
                category_id=item.category_id,
                title=item.title,
                unit_price_minor=item.unit_price_minor,
                currency_code=item.currency_code,
                pricing_revision=item.pricing_revision,
                available_quantity=(
                    None if balance is None else balance.quantity_on_hand - balance.reserved_quantity
                ),
                images=catalog_image_views(item),
            )
            for item, balance in rows
        ],
    )


@router.get(
    "/businesses/{business_stable_id}/branches",
    response_model=BuyerBranchListResponse,
    responses={404: {"model": ConsumerCatalogErrorResponse}, 503: {"model": ConsumerCatalogErrorResponse}},
)
def list_business_branches(
    business_stable_id: str,
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
    _principal: AuthenticatedPrincipal = Depends(get_current_principal),
) -> BuyerBranchListResponse | JSONResponse:
    """The branches a buyer can choose from, and when a closed one opens next."""
    if not settings.consumer_catalog_enabled:
        return _error(503, "authoritative_catalog_unavailable", "The catalog is not available yet.")
    application = _verified_application(session, business_stable_id)
    if application is None:
        return _error(404, "business_not_found", "Business not found.")

    available = buyer_branches(session, application_id=application.id, now=utc_now())
    return BuyerBranchListResponse(
        accepts_orders=available.accepts_orders,
        branches=[
            BuyerBranchView(
                branch_id=option.branch.id,
                name=option.branch.name,
                city=option.branch.city,
                address_text=option.branch.address_text,
                landmark=option.branch.landmark,
                is_open_now=option.is_open_now,
                accepts_orders=option.accepts_orders,
                next_open_day=option.next_opening.date() if option.next_opening else None,
                next_open_time=(
                    option.next_opening.strftime("%H:%M") if option.next_opening else None
                ),
                next_open_in_days=option.next_opening_in_days,
            )
            for option in available.branches
        ],
    )
