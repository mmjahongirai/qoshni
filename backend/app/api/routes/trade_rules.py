"""Minimum order, delivery fee and discounts of one business."""

from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.business_profile import BusinessProfileErrorResponse
from app.api.schemas.trade_rules import (
    DeliverySettingsBody,
    DiscountCreateRequest,
    DiscountListResponse,
    DiscountView,
    OrderRulesBody,
)
from app.core.database import get_db
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.business_profile import trade_rules
from app.services.business_profile.service import BusinessProfileError

router = APIRouter(prefix="/business/{business_id}", tags=["business-trade-rules"])

_ERRORS = {
    status: {"model": BusinessProfileErrorResponse} for status in (403, 404, 409)
}


def _error(session: Session, error: BusinessProfileError) -> JSONResponse:
    session.rollback()
    return JSONResponse(
        status_code=error.http_status,
        content=BusinessProfileErrorResponse(code=error.code.value, message=error.message).model_dump(),
    )


@router.get("/order-rules", response_model=OrderRulesBody, responses=_ERRORS)
def get_order_rules(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> OrderRulesBody | JSONResponse:
    result = trade_rules.get_order_rules(
        session, actor_user_id=principal.user_id, business_id=business_id
    )
    return _error(session, result) if isinstance(result, BusinessProfileError) else result


@router.put("/order-rules", response_model=OrderRulesBody, responses=_ERRORS)
def put_order_rules(
    business_id: uuid.UUID,
    body: OrderRulesBody,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> OrderRulesBody | JSONResponse:
    result = trade_rules.replace_order_rules(
        session, actor_user_id=principal.user_id, business_id=business_id, rules=body
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.get("/delivery-settings", response_model=DeliverySettingsBody, responses=_ERRORS)
def get_delivery_settings(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> DeliverySettingsBody | JSONResponse:
    result = trade_rules.get_delivery_settings(
        session, actor_user_id=principal.user_id, business_id=business_id
    )
    return _error(session, result) if isinstance(result, BusinessProfileError) else result


@router.put("/delivery-settings", response_model=DeliverySettingsBody, responses=_ERRORS)
def put_delivery_settings(
    business_id: uuid.UUID,
    body: DeliverySettingsBody,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> DeliverySettingsBody | JSONResponse:
    result = trade_rules.replace_delivery_settings(
        session, actor_user_id=principal.user_id, business_id=business_id, settings=body
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.get("/discounts", response_model=DiscountListResponse, responses=_ERRORS)
def get_discounts(
    business_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> DiscountListResponse | JSONResponse:
    result = trade_rules.list_discounts(
        session, actor_user_id=principal.user_id, business_id=business_id
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    return DiscountListResponse(discounts=result)


@router.post("/discounts", response_model=DiscountView, status_code=201, responses=_ERRORS)
def post_discount(
    business_id: uuid.UUID,
    body: DiscountCreateRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> DiscountView | JSONResponse:
    result = trade_rules.create_discount(
        session, actor_user_id=principal.user_id, business_id=business_id, request=body
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result


@router.post("/discounts/{discount_id}/end", response_model=DiscountView, responses=_ERRORS)
def post_discount_end(
    business_id: uuid.UUID,
    discount_id: uuid.UUID,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
) -> DiscountView | JSONResponse:
    result = trade_rules.end_discount(
        session,
        actor_user_id=principal.user_id,
        business_id=business_id,
        discount_id=discount_id,
    )
    if isinstance(result, BusinessProfileError):
        return _error(session, result)
    session.commit()
    return result
