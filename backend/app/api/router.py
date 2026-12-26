"""Versioned API router composition."""

from fastapi import APIRouter

from app.api.routes.auth import router as auth_router
from app.api.routes.business_onboarding import router as business_onboarding_router
from app.api.routes.business_onboarding_documents import (
    router as business_onboarding_documents_router,
)
from app.api.routes.business_onboarding_review import router as business_onboarding_review_router
from app.api.routes.health import router as health_router
from app.api.routes.consents import router as consents_router
from app.api.routes.me import router as me_router
from app.api.routes.notifications import router as notifications_router
from app.api.routes.saved_places import router as saved_places_router
from app.api.routes.search_discovery import router as search_discovery_router
from app.api.routes.business_catalog import router as business_catalog_router
from app.api.routes.business_orders import router as business_orders_router
from app.api.routes.checkout import router as checkout_router
from app.api.routes.consumer_catalog import router as consumer_catalog_router
from app.api.routes.inventory_maintenance import router as inventory_maintenance_router
from app.api.routes.online_payments import router as online_payments_router
from app.api.routes.orders import router as orders_router
from app.api.routes.payments import router as payments_router
from app.api.routes.push_devices import router as push_devices_router
from app.api.routes.business_profile import router as business_profile_router
from app.api.routes.second_factor import router as second_factor_router
from app.api.routes.support import router as support_router, staff_router as support_staff_router
from app.api.routes.trust import moderation_router, router as trust_router
from app.api.routes.trade_rules import router as trade_rules_router
from app.api.routes.business_staff import invitations_router, router as business_staff_router
from app.api.routes.wallets import router as wallets_router


api_router = APIRouter()
api_router.include_router(health_router)
api_router.include_router(auth_router)
api_router.include_router(me_router)
api_router.include_router(consents_router)
api_router.include_router(business_onboarding_router)
api_router.include_router(business_onboarding_documents_router)
api_router.include_router(business_onboarding_review_router)
api_router.include_router(search_discovery_router)
api_router.include_router(saved_places_router)
api_router.include_router(checkout_router)
api_router.include_router(consumer_catalog_router)
api_router.include_router(orders_router)
api_router.include_router(business_catalog_router)
api_router.include_router(business_orders_router)
api_router.include_router(inventory_maintenance_router)
api_router.include_router(wallets_router)
api_router.include_router(payments_router)
api_router.include_router(online_payments_router)
api_router.include_router(notifications_router)
api_router.include_router(trust_router)
api_router.include_router(moderation_router)
api_router.include_router(second_factor_router)
api_router.include_router(support_router)
api_router.include_router(support_staff_router)
api_router.include_router(push_devices_router)
# Last: its /business/{business_id} paths must not shadow the fixed /business/... routes.
api_router.include_router(business_profile_router)
api_router.include_router(business_staff_router)
api_router.include_router(trade_rules_router)
api_router.include_router(invitations_router)
