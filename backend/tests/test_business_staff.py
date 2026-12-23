"""Staff invitations, roles and branch limits over the HTTP API."""

from __future__ import annotations

import uuid
from collections.abc import Generator
from datetime import UTC, datetime, timedelta
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, update
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import get_settings
from app.core.database import get_db
from app.db.base import Base
from app.db.models.business_staff import BusinessStaff
from app.main import create_app
from app.services.demo_catalog.seed import (
    demo_application_id,
    demo_business_stable_id,
    seed_demo_catalog,
)

_BUYER = "+998900000001"
_OWNER = "+998900000002"
_WORKER = "+998900000003"
_CODE = "112358"
_BREAD = "baraka-fresh-bread"


@pytest.fixture
def engine(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    url = f"sqlite:///{(tmp_path / 'business_staff.db').as_posix()}"
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", "n" * 32)
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", f"{_BUYER},{_OWNER},{_WORKER}")
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", _CODE)
    monkeypatch.setenv("QOSHNI_CONSUMER_CATALOG_ENABLED", "true")
    get_settings.cache_clear()
    engine = create_engine(url, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    with Session(engine) as session:
        seed_demo_catalog(
            session,
            owner_phone_e164=_OWNER,
            opening_stock=100,
            now=datetime.now(UTC),
        )
        session.commit()
    yield engine
    engine.dispose()
    get_settings.cache_clear()


@pytest.fixture
def client(engine: Engine) -> Generator[TestClient, None, None]:
    factory = sessionmaker(bind=engine, autoflush=False, autocommit=False)

    def override_db() -> Generator[Session, None, None]:
        session = factory()
        try:
            yield session
        finally:
            session.close()

    application = create_app()
    application.dependency_overrides[get_db] = override_db
    yield TestClient(application)
    application.dependency_overrides.clear()


def _sign_in(client: TestClient, phone: str) -> dict[str, str]:
    challenge = client.post("/api/v1/auth/otp/challenges", json={"phone": phone})
    assert challenge.status_code == 202, challenge.text
    verified = client.post(
        "/api/v1/auth/otp/verify",
        json={"challenge_id": challenge.json()["challenge_id"], "code": _CODE},
    )
    assert verified.status_code == 200, verified.text
    return {"Authorization": f"Bearer {verified.json()['access_token']}"}


def _place_bread_order(
    client: TestClient, buyer: dict[str, str], quantity: int = 1, branch_id: str | None = None
) -> str:
    order = _try_bread_order(client, buyer, quantity, branch_id)
    assert order.status_code == 200, order.text
    return order.json()["order_id"]


def _try_bread_order(
    client: TestClient, buyer: dict[str, str], quantity: int = 1, branch_id: str | None = None
):
    lines = [
        {
            "business_stable_id": demo_business_stable_id("baraka-market"),
            "catalog_item_stable_id": _BREAD,
            "quantity": quantity,
        }
    ]
    quote = client.post(
        "/api/v1/checkout/quotes",
        headers=buyer,
        json={"fulfillment_type": "pickup", "lines": lines},
    )
    assert quote.status_code == 200, quote.text
    return client.post(
        "/api/v1/orders",
        headers={**buyer, "Idempotency-Key": str(uuid.uuid4())},
        json={
            "fulfillment_type": "pickup",
            "checkout_correlation_id": f"notify-{uuid.uuid4()}",
            "server_quote_id": quote.json()["quote_id"],
            "server_quote_revision": quote.json()["pricing_revision"],
            "lines": lines,
            **({} if branch_id is None else {"branch_id": branch_id}),
        },
    )


def _decision_url(order_id: str, decision: str) -> str:
    app_id = demo_application_id("baraka-market")
    return f"/api/v1/business/onboarding/applications/{app_id}/orders/{order_id}/{decision}"


def _inbox(client: TestClient, who: dict[str, str]) -> dict:
    response = client.get("/api/v1/notifications", headers=who)
    assert response.status_code == 200, response.text
    return response.json()


def _orders_url(business: str = "baraka-market") -> str:
    return f"/api/v1/business/onboarding/applications/{demo_application_id(business)}/orders"


def _items_url(business: str = "baraka-market") -> str:
    return f"/api/v1/business/onboarding/applications/{demo_application_id(business)}/catalog/items"


def _business_id(client: TestClient, owner: dict[str, str], key: str = "baraka-market") -> str:
    listed = client.get("/api/v1/business/mine", headers=owner).json()["businesses"]
    wanted = str(demo_application_id(key))
    return next(b["business_id"] for b in listed if b["application_id"] == wanted)


def _branch(client: TestClient, owner: dict[str, str], business_id: str, name: str) -> str:
    created = client.post(
        f"/api/v1/business/{business_id}/branches",
        headers=owner,
        json={"name": name, "city": "Toshkent", "address_text": "Chilonzor 9"},
    )
    assert created.status_code == 201, created.text
    return created.json()["branch_id"]


def _invite(client, owner, business_id: str, role: str = "operator", branch_ids=None, phone=_WORKER):
    return client.post(
        f"/api/v1/business/{business_id}/staff",
        headers=owner,
        json={"phone": phone, "role": role, "branch_ids": branch_ids},
    )


def _hire(client, owner, business_id: str, role: str = "operator", branch_ids=None):
    """Invite the worker and accept. Returns the worker's headers and staff id."""
    invited = _invite(client, owner, business_id, role, branch_ids)
    assert invited.status_code == 201, invited.text
    worker = _sign_in(client, _WORKER)
    staff_id = invited.json()["staff_id"]
    accepted = client.post(
        f"/api/v1/me/business-invitations/{staff_id}/acceptance", headers=worker
    )
    assert accepted.status_code == 204, accepted.text
    return worker, staff_id


def _order_ids(client: TestClient, who: dict[str, str]) -> set[str]:
    response = client.get(_orders_url(), headers=who)
    assert response.status_code == 200, response.text
    return {order["order_id"] for order in response.json()["orders"]}


def test_staff_endpoints_need_sign_in(client: TestClient) -> None:
    assert client.get(f"/api/v1/business/{uuid.uuid4()}/staff").status_code == 401
    assert client.get("/api/v1/me/business-invitations").status_code == 401


def test_invitation_gives_nothing_until_accepted(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    invited = _invite(client, owner, business_id, "manager")
    assert invited.status_code == 201, invited.text
    assert invited.json()["status"] == "invited"
    assert invited.json()["display_name"] is None

    worker = _sign_in(client, _WORKER)
    seen = client.get("/api/v1/me/business-invitations", headers=worker).json()["invitations"]
    assert [i["role"] for i in seen] == ["manager"]
    assert seen[0]["business_name"]
    assert client.get("/api/v1/business/mine", headers=worker).json()["businesses"] == []
    assert client.get(_orders_url(), headers=worker).status_code == 404
    assert client.get(f"/api/v1/business/{business_id}", headers=worker).status_code == 404


def test_invitation_belongs_to_the_invited_number_only(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    staff_id = _invite(client, owner, business_id).json()["staff_id"]

    stranger = _sign_in(client, _BUYER)
    assert client.get("/api/v1/me/business-invitations", headers=stranger).json() == {
        "invitations": []
    }
    for answer in ("acceptance", "decline"):
        url = f"/api/v1/me/business-invitations/{staff_id}/{answer}"
        assert client.post(url, headers=stranger).status_code == 404


def test_staff_of_one_business_cannot_reach_another(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    market = _business_id(client, owner)
    cafe = _business_id(client, owner, "samarkand-cafe")
    worker, _ = _hire(client, owner, market, "manager")

    mine = client.get("/api/v1/business/mine", headers=worker).json()["businesses"]
    assert [(b["business_id"], b["role"]) for b in mine] == [(market, "manager")]
    assert client.get(f"/api/v1/business/{cafe}", headers=worker).status_code == 404
    assert client.get(f"/api/v1/business/{cafe}/branches", headers=worker).status_code == 404
    assert client.get(f"/api/v1/business/{cafe}/staff", headers=worker).status_code == 404
    assert client.get(_orders_url("samarkand-cafe"), headers=worker).status_code == 404
    assert client.get(_items_url("samarkand-cafe"), headers=worker).status_code == 404


def test_operator_handles_orders_but_not_catalog_branches_or_staff(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    branch_id = _branch(client, owner, business_id, "Chilonzor")
    worker, staff_id = _hire(client, owner, business_id)
    order_id = _place_bread_order(client, _sign_in(client, _BUYER))

    assert _order_ids(client, worker) == {order_id}
    assert client.post(_decision_url(order_id, "acceptance"), headers=worker).status_code == 200
    done = client.post(
        _decision_url(order_id, "fulfillment"),
        headers=worker,
        json={"fulfillment_status": "ready"},
    )
    assert done.status_code == 200, done.text

    base = f"/api/v1/business/{business_id}"
    refused = [
        client.get(_items_url(), headers=worker),
        client.patch(f"{base}/branches/{branch_id}", headers=worker, json={"name": "X"}),
        client.post(
            f"{base}/branches",
            headers=worker,
            json={"name": "Y", "city": "Toshkent", "address_text": "Z"},
        ),
        client.get(f"{base}/staff", headers=worker),
        client.patch(f"{base}/staff/{staff_id}", headers=worker, json={"role": "manager"}),
    ]
    assert [r.status_code for r in refused] == [403] * len(refused)
    assert client.get(base, headers=worker).json()["role"] == "operator"


def test_manager_edits_catalog_and_branches_but_not_staff(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    branch_id = _branch(client, owner, business_id, "Chilonzor")
    worker, staff_id = _hire(client, owner, business_id, "manager")
    base = f"/api/v1/business/{business_id}"

    items = client.get(_items_url(), headers=worker)
    assert items.status_code == 200, items.text
    item_id = items.json()["items"][0]["catalog_item_id"]
    priced = client.patch(
        f"{_items_url()}/{item_id}/price", headers=worker, json={"unit_price_minor": 7777}
    )
    assert priced.status_code == 200, priced.text
    renamed = client.patch(
        f"{base}/branches/{branch_id}", headers=worker, json={"name": "Yangi nom"}
    )
    assert renamed.status_code == 200, renamed.text

    refused = [
        client.post(
            f"{base}/branches",
            headers=worker,
            json={"name": "Y", "city": "Toshkent", "address_text": "Z"},
        ),
        client.get(f"{base}/staff", headers=worker),
        _invite(client, worker, business_id, phone=_BUYER),
        client.delete(f"{base}/staff/{staff_id}", headers=worker),
    ]
    assert [r.status_code for r in refused] == [403] * len(refused)


def test_removed_staff_lose_access_at_once(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    worker, staff_id = _hire(client, owner, business_id)
    order_id = _place_bread_order(client, _sign_in(client, _BUYER))
    assert _order_ids(client, worker) == {order_id}

    url = f"/api/v1/business/{business_id}/staff/{staff_id}"
    assert client.delete(url, headers=owner).status_code == 204

    # The same, still valid, sign-in.
    assert client.get(_orders_url(), headers=worker).status_code == 404
    assert client.post(_decision_url(order_id, "acceptance"), headers=worker).status_code == 404
    assert client.get("/api/v1/business/mine", headers=worker).json()["businesses"] == []
    assert client.delete(url, headers=owner).status_code == 404
    assert client.get(f"/api/v1/business/{business_id}/staff", headers=owner).json() == {
        "staff": []
    }


def test_role_change_applies_to_the_next_request(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    worker, staff_id = _hire(client, owner, business_id, "manager")
    assert client.get(_items_url(), headers=worker).status_code == 200

    changed = client.patch(
        f"/api/v1/business/{business_id}/staff/{staff_id}",
        headers=owner,
        json={"role": "operator"},
    )
    assert changed.json()["role"] == "operator"
    assert client.get(_items_url(), headers=worker).status_code == 403


def test_branch_limited_operator_sees_only_that_branch(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    buyer = _sign_in(client, _BUYER)
    business_id = _business_id(client, owner)
    base = f"/api/v1/business/{business_id}"

    no_branch = _place_bread_order(client, buyer)
    first = _branch(client, owner, business_id, "Chilonzor")
    in_first = _place_bread_order(client, buyer)
    client.patch(f"{base}/branches/{first}", headers=owner, json={"status": "inactive"})
    second = _branch(client, owner, business_id, "Yunusobod")
    # A new buyer may not have three open orders, so somebody else places this one.
    in_second = _place_bread_order(client, owner)

    worker, staff_id = _hire(client, owner, business_id, branch_ids=[first])
    assert _order_ids(client, owner) == {no_branch, in_first, in_second}
    assert _order_ids(client, worker) == {in_first}
    for hidden in (no_branch, in_second):
        for decision in ("acceptance", "rejection"):
            refused = client.post(_decision_url(hidden, decision), headers=worker)
            assert refused.status_code == 404
    listed = client.get(f"{base}/branches", headers=worker).json()["branches"]
    assert [b["branch_id"] for b in listed] == [first]

    client.patch(f"{base}/staff/{staff_id}", headers=owner, json={"branch_ids": [second]})
    assert _order_ids(client, worker) == {in_second}
    client.patch(f"{base}/staff/{staff_id}", headers=owner, json={"branch_ids": None})
    assert _order_ids(client, worker) == {no_branch, in_first, in_second}


def test_branch_limited_manager_edits_only_that_branch(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    first = _branch(client, owner, business_id, "Chilonzor")
    second = _branch(client, owner, business_id, "Yunusobod")
    worker, _ = _hire(client, owner, business_id, "manager", [first])
    base = f"/api/v1/business/{business_id}/branches"

    assert client.patch(f"{base}/{first}", headers=worker, json={"name": "A"}).status_code == 200
    assert client.patch(f"{base}/{second}", headers=worker, json={"name": "B"}).status_code == 404


def test_order_goes_to_the_chosen_branch_when_the_business_runs_several(
    client: TestClient,
) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    _branch(client, owner, business_id, "Chilonzor")
    second = _branch(client, owner, business_id, "Yunusobod")
    _place_bread_order(client, _sign_in(client, _BUYER), branch_id=second)

    orders = client.get(_orders_url(), headers=owner).json()["orders"]
    assert [(o["branch_id"], o["branch_name"]) for o in orders] == [(second, "Yunusobod")]


def test_new_order_is_announced_to_staff_who_can_see_it(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    first = _branch(client, owner, business_id, "Chilonzor")
    worker, staff_id = _hire(client, owner, business_id, branch_ids=[first])
    buyer = _sign_in(client, _BUYER)
    seen = _place_bread_order(client, buyer)
    second = _branch(client, owner, business_id, "Yunusobod")
    _place_bread_order(client, buyer, branch_id=second)  # Outside this operator's limit.

    notices = _inbox(client, worker)["notifications"]
    assert [(n["kind"], n["order_id"]) for n in notices] == [("order_placed", seen)]
    assert len(_inbox(client, owner)["notifications"]) == 2


def test_invite_rules(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    market = _business_id(client, owner)
    cafe = _business_id(client, owner, "samarkand-cafe")
    cafe_branch = _branch(client, owner, cafe, "Kafe")

    own = _invite(client, owner, market, phone=_OWNER)
    assert (own.status_code, own.json()["code"]) == (409, "staff_is_owner")
    foreign = _invite(client, owner, market, branch_ids=[cafe_branch])
    assert (foreign.status_code, foreign.json()["code"]) == (404, "branch_not_found")
    assert client.get(f"/api/v1/business/{market}/staff", headers=owner).json()["staff"] == []
    assert _invite(client, owner, market, branch_ids=[]).status_code == 422
    assert _invite(client, owner, market, role="owner").status_code == 422

    first = _invite(client, owner, market)
    renewed = _invite(client, owner, market, "manager")
    assert renewed.json()["staff_id"] == first.json()["staff_id"]
    assert renewed.json()["role"] == "manager"
    _hire(client, owner, cafe)
    again = _invite(client, owner, cafe)
    assert (again.status_code, again.json()["code"]) == (409, "staff_exists")


def test_declined_person_can_be_invited_again(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    staff_id = _invite(client, owner, business_id).json()["staff_id"]
    worker = _sign_in(client, _WORKER)
    base = f"/api/v1/me/business-invitations/{staff_id}"

    assert client.post(f"{base}/decline", headers=worker).status_code == 204
    assert client.post(f"{base}/acceptance", headers=worker).status_code == 404
    worker, _ = _hire(client, owner, business_id)
    assert client.get(_orders_url(), headers=worker).status_code == 200


def test_expired_invitation_cannot_be_accepted(client: TestClient, engine: Engine) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    staff_id = _invite(client, owner, business_id).json()["staff_id"]
    with Session(engine) as session:
        session.execute(
            update(BusinessStaff).values(invited_at=datetime.now(UTC) - timedelta(days=15))
        )
        session.commit()
    worker = _sign_in(client, _WORKER)

    assert client.get("/api/v1/me/business-invitations", headers=worker).json() == {
        "invitations": []
    }
    url = f"/api/v1/me/business-invitations/{staff_id}/acceptance"
    assert client.post(url, headers=worker).status_code == 404
    _invite(client, owner, business_id)
    assert client.post(url, headers=worker).status_code == 204


def test_deleted_account_leaves_no_access_for_the_next_holder(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    worker, _ = _hire(client, owner, business_id)
    deleted = client.delete("/api/v1/me", headers=worker)
    assert deleted.status_code in (200, 204), deleted.text

    next_holder = _sign_in(client, _WORKER)
    assert client.get(_orders_url(), headers=next_holder).status_code == 404
    assert client.get(f"/api/v1/business/{business_id}/staff", headers=owner).json() == {
        "staff": []
    }
