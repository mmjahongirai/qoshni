"""Payme and Click payments for accepted orders, with fake accounts and no network."""

from __future__ import annotations

import base64
import json
import uuid
from collections.abc import Callable
from datetime import timedelta
from urllib.parse import parse_qs, urlsplit

import pytest
from fastapi.testclient import TestClient
from pydantic import ValidationError
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.core.config import Settings, get_settings
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.provider_payment import ProviderPayment
from app.domain.payment_merchants import parse_merchants
from app.services.auth.time_utils import utc_now
from app.services.online_payments.click import signature
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _decision_url,
    _place_bread_order,
    client,
    engine,
)
from tests.test_trade_rules import shop  # noqa: F401

_PAYME_KEY = "fake-payme-key-for-tests"
_CLICK_KEY = "fake-click-key-for-tests"
_WEBHOOK = "/api/v1/payments/providers/payme/webhook"
_CLICK = "/api/v1/payments/providers/click"
_CASH_DESK = "cashdesk01"


def _accounts(business_id: str) -> list[dict]:
    return [
        {
            "provider": "payme",
            "business_id": business_id,
            "merchant_id": _CASH_DESK,
            "secret_key": _PAYME_KEY,
        },
        {
            "provider": "click",
            "business_id": business_id,
            "merchant_id": "77",
            "service_id": "555",
            "secret_key": _CLICK_KEY,
        },
    ]


@pytest.fixture
def configure(monkeypatch: pytest.MonkeyPatch) -> Callable[..., None]:
    def change(accounts: list[dict], *, enabled: bool = True) -> None:
        monkeypatch.setenv("QOSHNI_ONLINE_PAYMENTS_ENABLED", str(enabled).lower())
        monkeypatch.setenv("QOSHNI_ONLINE_PAYMENT_MERCHANTS", json.dumps(accounts))
        monkeypatch.setenv("QOSHNI_ONLINE_PAYMENT_RETURN_URL", "https://shop.test/orders")
        get_settings.cache_clear()

    return change


@pytest.fixture
def paying(client: TestClient, shop, configure):
    """Accounts of the bread shop, and an order it has accepted."""
    owner, buyer, base, price = shop
    business_id = base.rsplit("/", 1)[1]
    configure(_accounts(business_id))
    order_id = _place_bread_order(client, buyer, 2)
    accepted = client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert accepted.status_code == 200, accepted.text
    return owner, buyer, order_id, price * 2, business_id


def _rpc(client: TestClient, method: str, key: str = _PAYME_KEY, **params) -> dict:
    token = base64.b64encode(f"Paycom:{key}".encode()).decode()
    reply = client.post(
        _WEBHOOK,
        headers={"Authorization": f"Basic {token}", "Content-Type": "text/json; charset=UTF-8"},
        content=json.dumps({"id": 7, "method": method, "params": params}),
    )
    assert reply.status_code == 200, reply.text
    assert reply.json()["id"] == 7
    return reply.json()


def _now_ms() -> int:
    return int(utc_now().timestamp() * 1000)


def _payme(order_id: str, total: int, **changes) -> dict:
    return {
        "id": "a" * 24,
        "time": _now_ms(),
        "amount": total * 100,
        "account": {"order_id": order_id},
        **changes,
    }


def _click(client: TestClient, step: str, order_id: str, total: int, **changes) -> dict:
    form = {
        "click_trans_id": "9001",
        "service_id": "555",
        "click_paydoc_id": "1",
        "merchant_trans_id": order_id,
        "amount": f"{total}.00",
        "action": "1" if step == "complete" else "0",
        "error": "0",
        "error_note": "ok",
        "sign_time": "2026-12-24 12:00:00",
        **changes,
    }
    form.setdefault("sign_string", signature(form, _CLICK_KEY, complete=step == "complete"))
    reply = client.post(f"{_CLICK}/{step}", data=form)
    assert reply.status_code == 200, reply.text
    return reply.json()


def _seen(client: TestClient, buyer: dict, order_id: str) -> tuple[str, str, list[str]]:
    order = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    return order["payment_status"], order["payment_method"], order["online_payment_providers"]


def _link(client: TestClient, buyer: dict, order_id: str, provider: str):
    return client.post(
        f"/api/v1/orders/{order_id}/online-payment", headers=buyer, json={"provider": provider}
    )


def _age(engine: Engine, hours: int) -> None:
    with Session(engine) as session:
        payment = session.scalars(select(ProviderPayment)).one()
        payment.created_at = utc_now() - timedelta(hours=hours)
        session.commit()


def test_everything_is_off_by_default(client: TestClient, shop) -> None:
    owner, buyer, _, price = shop
    order_id = _place_bread_order(client, buyer)
    client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert _seen(client, buyer, order_id) == ("unpaid", "cash", [])
    assert _link(client, buyer, order_id, "payme").status_code == 409
    params = _payme(order_id, price)
    assert _rpc(client, "CreateTransaction", **params)["error"]["code"] == -32504
    assert _click(client, "prepare", order_id, price)["error"] == -1
    assert _seen(client, buyer, order_id) == ("unpaid", "cash", [])


def test_the_buyer_gets_a_link_with_the_exact_total(client: TestClient, paying) -> None:
    owner, buyer, order_id, total, _ = paying
    assert _seen(client, buyer, order_id) == ("unpaid", "cash", ["payme", "click"])
    [listed] = client.get("/api/v1/orders", headers=buyer).json()["orders"]
    assert listed["online_payment_providers"] == ["payme", "click"]

    payme = _link(client, buyer, order_id, "payme").json()["url"]
    host, packed = payme.rsplit("/", 1)
    assert host == "https://checkout.paycom.uz"
    assert base64.b64decode(packed).decode() == (
        f"m={_CASH_DESK};ac.order_id={order_id};a={total * 100};c=https://shop.test/orders"
    )
    click = urlsplit(_link(client, buyer, order_id, "click").json()["url"])
    assert (click.netloc, click.path) == ("my.click.uz", "/services/pay/")
    assert parse_qs(click.query) == {
        "service_id": ["555"],
        "merchant_id": ["77"],
        "amount": [f"{total}.00"],
        "transaction_param": [order_id],
        "return_url": ["https://shop.test/orders"],
    }
    assert _link(client, owner, order_id, "payme").status_code == 404
    assert _link(client, buyer, order_id, "wallet").status_code == 422
    assert _seen(client, buyer, order_id)[0] == "unpaid"


def test_an_order_waiting_for_the_shop_cannot_be_paid(client: TestClient, shop, configure) -> None:
    _, buyer, base, price = shop
    configure(_accounts(base.rsplit("/", 1)[1]))
    order_id = _place_bread_order(client, buyer)
    assert _seen(client, buyer, order_id)[2] == []
    assert _link(client, buyer, order_id, "click").status_code == 409
    error = _rpc(client, "CheckPerformTransaction", **_payme(order_id, price))["error"]
    assert (error["code"], error["data"]) == (-31051, "order_id")
    assert _click(client, "prepare", order_id, price)["error"] == -9


def test_payme_pays_once_and_repeats_the_same_answers(client: TestClient, paying) -> None:
    owner, buyer, order_id, total, _ = paying
    params = _payme(order_id, total)
    assert _rpc(client, "CheckPerformTransaction", **params)["result"] == {"allow": True}
    assert _seen(client, buyer, order_id)[0] == "unpaid"

    created = _rpc(client, "CreateTransaction", **params)["result"]
    assert created["state"] == 1 and abs(created["create_time"] - _now_ms()) < 60_000
    assert _rpc(client, "CreateTransaction", **params)["result"] == created
    assert _seen(client, buyer, order_id) == ("payment_pending", "payme", [])
    # Meanwhile nobody else can take money for it.
    other = _payme(order_id, total, id="b" * 24)
    assert _rpc(client, "CreateTransaction", **other)["error"]["code"] == -31008
    assert _rpc(client, "CheckPerformTransaction", **other)["error"]["code"] == -31052
    assert _click(client, "prepare", order_id, total)["error"] == -7
    cash = _decision_url(order_id, "cash-collected")
    assert client.post(cash, headers=owner).status_code == 409

    done = _rpc(client, "PerformTransaction", id=params["id"])["result"]
    assert (done["state"], done["transaction"]) == (2, created["transaction"])
    assert _rpc(client, "PerformTransaction", id=params["id"])["result"] == done
    assert _seen(client, buyer, order_id) == ("paid", "payme", [])
    assert _rpc(client, "CreateTransaction", **params)["error"]["code"] == -31008
    assert _rpc(client, "CreateTransaction", **other)["error"]["code"] == -31051
    assert client.post(cash, headers=owner).status_code == 409

    status = _rpc(client, "CheckTransaction", id=params["id"])["result"]
    assert status == {
        "create_time": created["create_time"],
        "perform_time": done["perform_time"],
        "cancel_time": 0,
        "transaction": created["transaction"],
        "state": 2,
        "reason": None,
    }
    at = params["time"]
    [listed] = _rpc(client, "GetStatement", **{"from": at, "to": at})["result"]["transactions"]
    assert listed == {
        "id": params["id"],
        "time": at,
        "amount": total * 100,
        "account": {"order_id": order_id},
        **status,
    }
    later = _rpc(client, "GetStatement", **{"from": at + 1, "to": at + 9})["result"]
    assert later == {"transactions": []}


def test_payme_cancel_frees_the_order_and_refund_marks_it(client: TestClient, paying) -> None:
    owner, buyer, order_id, total, _ = paying
    first = _payme(order_id, total)
    _rpc(client, "CreateTransaction", **first)
    cancelled = _rpc(client, "CancelTransaction", id=first["id"], reason=3)["result"]
    assert cancelled["state"] == -1 and cancelled["cancel_time"] > 0
    assert _rpc(client, "CancelTransaction", id=first["id"], reason=5)["result"] == cancelled
    assert _rpc(client, "CheckTransaction", id=first["id"])["result"]["reason"] == 3
    assert _rpc(client, "PerformTransaction", id=first["id"])["error"]["code"] == -31008
    assert _seen(client, buyer, order_id) == ("unpaid", "cash", ["payme", "click"])

    second = _payme(order_id, total, id="b" * 24)
    _rpc(client, "CreateTransaction", **second)
    _rpc(client, "PerformTransaction", id=second["id"])
    refunded = _rpc(client, "CancelTransaction", id=second["id"], reason=5)["result"]
    assert refunded["state"] == -2
    assert _rpc(client, "CancelTransaction", id=second["id"], reason=5)["result"] == refunded
    assert _seen(client, buyer, order_id) == ("refunded", "payme", [])
    cash = client.post(_decision_url(order_id, "cash-collected"), headers=owner)
    assert cash.status_code == 409


def test_payme_refuses_wrong_requests(client: TestClient, paying) -> None:
    _, buyer, order_id, total, _ = paying
    good = _payme(order_id, total)

    def code(method: str, **params) -> int:
        return _rpc(client, method, **params)["error"]["code"]

    assert code("CreateTransaction", key="wrong-key", **good) == -32504
    assert code("CreateTransaction", key=_CLICK_KEY, **good) == -32504
    assert code("CreateTransaction", **{**good, "amount": total}) == -31001
    assert code("CreateTransaction", **{**good, "time": _now_ms() - 13 * 3_600_000}) == -31008
    for account in ({}, {"order_id": 5}, {"order_id": "x"}, {"order_id": str(uuid.uuid4())}):
        assert code("CheckPerformTransaction", **{**good, "account": account}) == -31050
    for wrong in ({"amount": "1"}, {"amount": True}, {"amount": 2**70}, {"id": None}, {"account": 1}):
        assert code("CreateTransaction", **{**good, **wrong}) == -32600
    assert code("PerformTransaction", id="c" * 24) == -31003
    assert code("CancelTransaction", id="c" * 24, reason=1) == -31003
    assert code("SetFiscalData", id="c" * 24) == -32601

    token = base64.b64encode(f"Paycom:{_PAYME_KEY}".encode()).decode()
    for header, body, expected in (
        (f"Basic {token}", b"{not json", -32700),
        (f"Basic {token}", b"[]", -32600),
        (f"Basic {token}", b'{"method": "CheckTransaction"}', -32600),
        ("Basic %%%", b"{}", -32504),
        (f"Bearer {token}", b"{}", -32504),
        (None, b"{}", -32504),
    ):
        headers = {} if header is None else {"Authorization": header}
        reply = client.post(_WEBHOOK, headers=headers, content=body)
        assert (reply.status_code, reply.json()["error"]["code"]) == (200, expected)
    assert _seen(client, buyer, order_id)[0] == "unpaid"


def test_an_unfinished_payment_expires_after_twelve_hours(
    client: TestClient, engine: Engine, paying
) -> None:
    owner, buyer, order_id, total, _ = paying
    params = _payme(order_id, total)
    _rpc(client, "CreateTransaction", **params)
    _age(engine, 11)
    assert _link(client, buyer, order_id, "payme").status_code == 409
    _age(engine, 13)
    assert _rpc(client, "PerformTransaction", id=params["id"])["error"]["code"] == -31008
    status = _rpc(client, "CheckTransaction", id=params["id"])["result"]
    assert (status["state"], status["reason"]) == (-1, 4)
    assert _seen(client, buyer, order_id)[0] == "unpaid"


def test_the_shop_can_take_cash_after_an_abandoned_payment(
    client: TestClient, engine: Engine, paying
) -> None:
    owner, buyer, order_id, total, _ = paying
    prepared = _click(client, "prepare", order_id, total)
    _age(engine, 13)
    taken = client.post(_decision_url(order_id, "cash-collected"), headers=owner)
    assert taken.status_code == 200, taken.text
    assert _seen(client, buyer, order_id) == ("paid", "cash", [])
    # Click gives the money back when it hears -9.
    late = _click(
        client, "complete", order_id, total, merchant_prepare_id=str(prepared["merchant_prepare_id"])
    )
    assert late["error"] == -9
    assert _seen(client, buyer, order_id) == ("paid", "cash", [])


def test_click_pays_once(client: TestClient, paying) -> None:
    _, buyer, order_id, total, _ = paying
    prepared = _click(client, "prepare", order_id, total)
    number = prepared["merchant_prepare_id"]
    assert prepared == {
        "click_trans_id": 9001,
        "merchant_trans_id": order_id,
        "merchant_prepare_id": number,
        "error": 0,
        "error_note": "Success",
    }
    assert type(number) is int
    assert _click(client, "prepare", order_id, total) == prepared
    assert _click(client, "prepare", order_id, total, click_trans_id="9002")["error"] == -7
    assert _seen(client, buyer, order_id) == ("payment_pending", "click", [])

    done = _click(client, "complete", order_id, total, merchant_prepare_id=str(number))
    assert (done["error"], done["merchant_confirm_id"]) == (0, number)
    again = _click(client, "complete", order_id, total, merchant_prepare_id=str(number))
    assert again["error"] == -4
    assert _click(client, "prepare", order_id, total)["error"] == -4
    assert _click(client, "prepare", order_id, total, click_trans_id="9003")["error"] == -4
    assert _seen(client, buyer, order_id) == ("paid", "click", [])


def test_click_reports_a_failed_payment(client: TestClient, paying) -> None:
    _, buyer, order_id, total, _ = paying
    number = str(_click(client, "prepare", order_id, total)["merchant_prepare_id"])
    failed = _click(client, "complete", order_id, total, merchant_prepare_id=number, error="-5017")
    assert failed["error"] == -9
    assert _seen(client, buyer, order_id) == ("unpaid", "cash", ["payme", "click"])
    assert _click(client, "complete", order_id, total, merchant_prepare_id=number)["error"] == -9
    assert _click(client, "prepare", order_id, total)["error"] == -9
    assert _click(client, "prepare", order_id, total, click_trans_id="9002")["error"] == 0


def test_click_refuses_wrong_requests(client: TestClient, paying) -> None:
    _, buyer, order_id, total, _ = paying

    def code(step: str = "prepare", order: str = order_id, **changes) -> int:
        return _click(client, step, order, total, **changes)["error"]

    assert code(sign_string="0" * 32) == -1
    assert code(sign_string="ё") == -1
    assert code(service_id="556") == -1
    assert code(action="1") == -3
    assert code(order=str(uuid.uuid4())) == -5
    assert code(order="x") == -5
    for amount in (f"{total}.01", "NaN", "1e3", "-1", ""):
        assert code(amount=amount) == -2
    assert code(error="x") == -8
    assert code(click_trans_id="x") == -8
    assert client.post(f"{_CLICK}/prepare").json()["error"] == -1
    assert code("complete", merchant_prepare_id="999") == -6
    assert code("complete", merchant_prepare_id="x") == -6
    number = str(_click(client, "prepare", order_id, total)["merchant_prepare_id"])
    assert code("complete", merchant_prepare_id=number, amount=f"{total - 1}") == -2
    assert code("complete", order=str(uuid.uuid4()), merchant_prepare_id=number) == -6
    assert _seen(client, buyer, order_id)[0] == "payment_pending"


def test_an_account_reaches_only_its_own_shop(client: TestClient, paying, configure) -> None:
    _, buyer, order_id, total, business_id = paying
    params = _payme(order_id, total)
    _rpc(client, "CreateTransaction", **params)
    stranger = {**_accounts(str(uuid.uuid4()))[0], "merchant_id": "x", "secret_key": "another-key"}
    configure([*_accounts(business_id), stranger])
    for method in ("PerformTransaction", "CheckTransaction", "CancelTransaction"):
        reply = _rpc(client, method, key="another-key", id=params["id"], reason=1)
        assert reply["error"]["code"] == -31003
    other = _payme(order_id, total, id="b" * 24)
    assert _rpc(client, "CreateTransaction", key="another-key", **other)["error"]["code"] == -31050
    period = {"from": 0, "to": _now_ms() + 1}
    statement = _rpc(client, "GetStatement", key="another-key", **period)["result"]
    assert statement == {"transactions": []}
    configure([stranger])
    assert _seen(client, buyer, order_id)[2] == []


def test_switching_off_lets_a_started_payment_finish(
    client: TestClient, paying, configure
) -> None:
    _, buyer, order_id, total, business_id = paying
    params = _payme(order_id, total)
    _rpc(client, "CreateTransaction", **params)
    configure(_accounts(business_id), enabled=False)
    assert _rpc(client, "PerformTransaction", id=params["id"])["result"]["state"] == 2
    assert _seen(client, buyer, order_id)[0] == "paid"
    second = _place_bread_order(client, buyer)
    fresh = _payme(second, total // 2, id="b" * 24)
    assert _rpc(client, "CreateTransaction", **fresh)["error"]["code"] == -31051


def test_the_database_refuses_a_second_live_payment(
    client: TestClient, engine: Engine, paying
) -> None:
    _, _, order_id, total, _ = paying
    _rpc(client, "CreateTransaction", **_payme(order_id, total))
    with Session(engine) as session:
        assert session.get(ConsumerOrder, uuid.UUID(order_id)).payment_method == "payme"
        session.add(
            ProviderPayment(
                provider="click",
                external_id="1",
                merchant_ref="555",
                order_id=uuid.UUID(order_id),
                amount_minor=total,
                state="created",
                provider_time_ms=0,
            )
        )
        with pytest.raises(IntegrityError):
            session.flush()


def test_bad_accounts_stop_the_server_without_showing_keys() -> None:
    payme, click = _accounts(str(uuid.uuid4()))
    assert len(parse_merchants(json.dumps([payme, click]))) == 2
    assert parse_merchants(" ") == ()
    for wrong in (
        "not json " + _PAYME_KEY,
        json.dumps(payme),
        json.dumps([{**payme, "service_id": "1"}]),
        json.dumps([{**click, "service_id": None}]),
        json.dumps([{**payme, "merchant_id": "a;b"}]),
        json.dumps([payme, payme]),
        json.dumps([payme, {**payme, "business_id": str(uuid.uuid4()), "merchant_id": "z"}]),
    ):
        with pytest.raises(ValidationError) as caught:
            Settings(_env_file=None, online_payment_merchants=wrong)
        assert _PAYME_KEY not in str(caught.value) and _CLICK_KEY not in str(caught.value)
    with pytest.raises(ValidationError):
        Settings(_env_file=None, online_payments_enabled=True)
    for address in ("https://x.test/;a=1", "https://x.test/?a=1", "http://x.test"):
        with pytest.raises(ValidationError):
            Settings(_env_file=None, online_payment_return_url=address)
