"""Payme and Click racing for one order on PostgreSQL. Skipped without a test URL."""

from __future__ import annotations

import json
import threading
import uuid
from concurrent.futures import ThreadPoolExecutor

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import Business
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.provider_payment import ProviderPayment
from app.services.auth.time_utils import utc_now
from app.services.online_payments import click
from app.services.online_payments.payme import PaymeError, PaymeMerchantApi
from tests.test_payment_postgres import _seed, engine, pytestmark  # noqa: F401 (fixtures)

_KEY = "fake-key-for-tests"


def _accepted_order(engine) -> tuple[uuid.UUID, Settings]:
    _, order_id, _ = _seed(engine)
    with Session(engine) as session:
        application_id = session.scalars(select(BusinessOnboardingApplication.id)).one()
        business = Business(application_id=application_id, display_name="Baraka", status="active")
        session.add(business)
        session.get(ConsumerOrder, order_id).status = "accepted"
        session.commit()
        shop = {"business_id": str(business.id), "merchant_id": "1", "secret_key": _KEY}
    accounts = [{**shop, "provider": "payme"}, {**shop, "provider": "click", "service_id": "5"}]
    settings = Settings(
        _env_file=None,
        online_payments_enabled=True,
        online_payment_merchants=json.dumps(accounts),
    )
    return order_id, settings


def _payme(engine, settings: Settings, method: str, params: dict, gate: threading.Barrier):
    with Session(engine) as session:
        api = PaymeMerchantApi(session, settings, settings.payment_merchants[0], utc_now())
        gate.wait(10)
        try:
            result = api.call(method, params)
        except PaymeError as error:
            result = error.code
        session.commit()
        return result


def _create(order_id: uuid.UUID, external_id: str) -> dict:
    return {
        "id": external_id,
        "time": int(utc_now().timestamp() * 1000),
        "amount": 10_000,
        "account": {"order_id": str(order_id)},
    }


def test_two_providers_cannot_both_take_the_order(engine) -> None:  # noqa: F811
    order_id, settings = _accepted_order(engine)
    gate = threading.Barrier(2)

    def prepare() -> int:
        form = {
            "click_trans_id": "9",
            "service_id": "5",
            "merchant_trans_id": str(order_id),
            "amount": "100",
            "action": "0",
            "error": "0",
            "sign_time": "2026-12-24 12:00:00",
        }
        form["sign_string"] = click.signature(form, _KEY, complete=False)
        with Session(engine) as session:
            gate.wait(10)
            reply = click.answer(session, settings, form, complete=False, now=utc_now())
            session.commit()
            return reply["error"]

    with ThreadPoolExecutor(2) as pool:
        by_payme = pool.submit(
            _payme, engine, settings, "CreateTransaction", _create(order_id, "a"), gate
        )
        by_click = pool.submit(prepare)
        outcome = (isinstance(by_payme.result(30), dict), by_click.result(30))
    assert outcome in {(True, -7), (False, 0)}
    with Session(engine) as session:
        assert session.scalar(select(func.count()).select_from(ProviderPayment)) == 1


def test_the_same_call_sent_twice_at_once_gets_one_answer(engine) -> None:  # noqa: F811
    order_id, settings = _accepted_order(engine)
    create = _create(order_id, "a")
    for method, params in (("CreateTransaction", create), ("PerformTransaction", {"id": "a"})):
        gate = threading.Barrier(2)
        with ThreadPoolExecutor(2) as pool:
            calls = [
                pool.submit(_payme, engine, settings, method, params, gate) for _ in range(2)
            ]
            first, second = (call.result(30) for call in calls)
        assert isinstance(first, dict) and first == second
    with Session(engine) as session:
        assert session.get(ConsumerOrder, order_id).payment_status == "paid"
        assert session.scalars(select(ProviderPayment.state)).one() == "performed"
