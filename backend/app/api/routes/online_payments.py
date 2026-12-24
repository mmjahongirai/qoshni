"""Paying for an accepted order through Payme or Click.

The buyer asks for a link and pays on the provider's page. The provider then
calls the webhooks here; only those calls mark an order as paid.
"""

from __future__ import annotations

import uuid
from typing import Any

from fastapi import APIRouter, Depends, Header, Request
from fastapi.responses import JSONResponse
from pydantic import BaseModel
from sqlalchemy.orm import Session

from app.api.deps.access import get_current_principal
from app.api.schemas.order_placement import OrderPlacementErrorResponse
from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.models.consumer_orders import ConsumerOrder
from app.domain.online_payment import OnlinePaymentProvider
from app.services.auth.principal import AuthenticatedPrincipal
from app.services.auth.time_utils import utc_now
from app.services.online_payments import click, payme
from app.services.online_payments.checkout import checkout_url, payment_options
from app.services.online_payments.payments import release_expired_payment

router = APIRouter(tags=["online-payments"])


class OnlinePaymentRequest(BaseModel):
    provider: OnlinePaymentProvider


class OnlinePaymentLink(BaseModel):
    provider: OnlinePaymentProvider
    url: str


def _error(status: int, code: str, message: str) -> JSONResponse:
    return JSONResponse(
        status_code=status,
        content=OrderPlacementErrorResponse(code=code, message=message).model_dump(),
    )


@router.post(
    "/orders/{order_id}/online-payment",
    response_model=OnlinePaymentLink,
    responses={
        404: {"model": OrderPlacementErrorResponse},
        409: {"model": OrderPlacementErrorResponse},
    },
)
def post_online_payment(
    order_id: uuid.UUID,
    body: OnlinePaymentRequest,
    principal: AuthenticatedPrincipal = Depends(get_current_principal),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> OnlinePaymentLink | JSONResponse:
    """A link to the provider's payment page. Nothing is charged here."""
    order = session.get(ConsumerOrder, order_id)
    if order is None or order.buyer_user_id != principal.user_id:
        return _error(404, "not_found", "Order not found.")
    release_expired_payment(session, order.id, utc_now())
    session.commit()
    merchant = payment_options(session, settings, order).get(body.provider)
    if merchant is None:
        return _error(409, "online_payment_unavailable", "This order cannot be paid online now.")
    return OnlinePaymentLink(
        provider=body.provider, url=checkout_url(settings, merchant, order)
    )


async def _raw_body(request: Request) -> bytes:
    return await request.body()


async def _form(request: Request) -> dict[str, str]:
    form = await request.form()
    return {name: value for name, value in form.items() if isinstance(value, str)}


@router.post("/payments/providers/payme/webhook")
def post_payme_webhook(
    body: bytes = Depends(_raw_body),
    authorization: str | None = Header(default=None),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> dict[str, Any]:
    reply = payme.answer(
        session, settings, authorization=authorization, body=body, now=utc_now()
    )
    # Refusals are saved too: they may have closed an expired payment.
    session.commit()
    return reply


def _click(session: Session, settings: Settings, form: dict[str, str], *, complete: bool):
    reply = click.answer(session, settings, form, complete=complete, now=utc_now())
    session.commit()
    return reply


@router.post("/payments/providers/click/prepare")
def post_click_prepare(
    form: dict[str, str] = Depends(_form),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> dict[str, Any]:
    return _click(session, settings, form, complete=False)


@router.post("/payments/providers/click/complete")
def post_click_complete(
    form: dict[str, str] = Depends(_form),
    session: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> dict[str, Any]:
    return _click(session, settings, form, complete=True)
