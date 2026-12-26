"""Consumer read access to a verified business's active offerings."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse, Response
from sqlalchemy import select
from sqlalchemy.orm import Session, selectinload

from app.api.catalog_image_views import catalog_image_views, image_view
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
    ShopListResponse,
    ShopView,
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
from app.domain.business_onboarding import BusinessServiceCategory
from app.domain.checkout_limits import CHECKOUT_CURRENCY_UZS
from app.domain.consumer_catalog import PRODUCT_IMAGE_SIZES, ConsumerCatalogItemStatus
from app.services.auth.time_utils import utc_now
from app.services.business_profile.serving_branch import buyer_branches
from app.services.checkout.catalog_media import media_storage_key
from app.services.checkout.shop_directory import (
    SHOP_PAGE_MAX,
    UNAVAILABLE_CATEGORIES,
    Shop,
    is_open_to_buyers,
    list_shops,
    shop_title,
)
from app.services.object_storage.errors import StorageError, StorageObjectNotFoundError
from app.services.object_storage.port import StoragePort
from app.services.search_discovery.stable_ids import (
    application_id_from_stable_id,
    stable_id_for_application,
)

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
    return application if is_open_to_buyers(application) else None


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
            if top.parent_id is None and top.slug not in UNAVAILABLE_CATEGORIES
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
    "/businesses",
    response_model=ShopListResponse,
    responses={503: {"model": ConsumerCatalogErrorResponse}},
)
def list_businesses(
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
    category: BusinessServiceCategory | None = None,
    q: str = Query(default="", max_length=120),
    latitude: float | None = Query(default=None, ge=-90, le=90),
    longitude: float | None = Query(default=None, ge=-180, le=180),
    business_id: list[str] | None = Query(default=None, max_length=SHOP_PAGE_MAX),
    limit: int = Query(default=20, ge=1, le=SHOP_PAGE_MAX),
    offset: int = Query(default=0, ge=0, le=100_000),
) -> ShopListResponse | JSONResponse:
    """Shops to order from, nearest first when a place is given. Open to everyone."""
    if not settings.consumer_catalog_enabled:
        return _error(503, "authoritative_catalog_unavailable", "The catalog is not available yet.")
    wanted = None
    if business_id is not None:
        wanted = [found for raw in business_id if (found := application_id_from_stable_id(raw))]
    shops, has_more = list_shops(
        session,
        now=utc_now(),
        limit=limit,
        offset=offset,
        category=category,
        query=q,
        near=None if latitude is None or longitude is None else (latitude, longitude),
        application_ids=wanted,
    )
    return ShopListResponse(businesses=[_shop_view(shop) for shop in shops], has_more=has_more)


def _shop_view(shop: Shop) -> ShopView:
    branch = shop.branch
    # When every branch is closed, the one that opens first.
    openings = [
        (option.next_opening, option.next_opening_in_days)
        for option in shop.branches.branches
        if option.next_opening is not None
    ]
    opening = None if shop.branches.accepts_orders or not openings else min(openings)
    return ShopView(
        business_stable_id=stable_id_for_application(shop.application.id),
        title=shop_title(shop.application),
        service_category=shop.application.service_category,
        item_count=shop.item_count,
        matched_items=shop.matched_items,
        cover=None if shop.cover is None else image_view(shop.cover),
        review_count=shop.review_count,
        average_rating=shop.average_rating,
        accepts_orders=shop.branches.accepts_orders,
        next_open_time=None if opening is None else opening[0].strftime("%H:%M"),
        next_open_in_days=None if opening is None else opening[1],
        branch_count=len(shop.branches.branches),
        city=None if branch is None else branch.city,
        address_text=None if branch is None else branch.address_text,
        latitude=None if branch is None else branch.latitude,
        longitude=None if branch is None else branch.longitude,
        distance_m=shop.distance_m,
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

    return ConsumerCatalogResponse(
        business_stable_id=business_stable_id,
        business_title=shop_title(application),
        service_category=application.service_category,
        items=[
            ConsumerCatalogItemView(
                catalog_item_stable_id=item.catalog_item_stable_id,
                offering_kind=item.offering_kind,
                category_id=item.category_id,
                title=item.title,
                description=item.description,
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
