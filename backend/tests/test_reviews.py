"""Reviews of received orders, the shop's answer, reports and moderation."""

from __future__ import annotations

import uuid

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.identity import User
from app.db.models.platform_roles import UserPlatformRoleAssignment
from app.db.models.trust import Report, Review
from app.domain import trust
from app.services.demo_catalog.seed import demo_business_stable_id
from app.services.auth.time_utils import utc_now
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _OWNER,
    _WORKER,
    _decision_url,
    _place_bread_order,
    _sign_in,
    client,
    engine,
)
from tests.test_trade_rules import shop  # noqa: F401

_SHOP = demo_business_stable_id("baraka-market")
_PUBLIC = f"/api/v1/catalog/businesses/{_SHOP}/reviews"


def _received(client: TestClient, owner: dict, buyer: dict) -> str:
    order_id = _place_bread_order(client, buyer)
    assert client.post(_decision_url(order_id, "acceptance"), headers=owner).status_code == 200
    done = client.post(
        _decision_url(order_id, "fulfillment"),
        headers=owner,
        json={"fulfillment_status": "fulfilled"},
    )
    assert done.status_code == 200, done.text
    return order_id


def _review(client: TestClient, buyer: dict, order_id: str, rating=5, text: str | None = None):
    return client.post(
        f"/api/v1/orders/{order_id}/review", headers=buyer, json={"rating": rating, "text": text}
    )


def _seen(client: TestClient, buyer: dict, order_id: str) -> tuple[bool, int | None]:
    order = client.get(f"/api/v1/orders/{order_id}", headers=buyer).json()
    [listed] = [
        row
        for row in client.get("/api/v1/orders", headers=buyer).json()["orders"]
        if row["order_id"] == order_id
    ]
    assert (listed["can_review"], listed["my_rating"]) == (order["can_review"], order["my_rating"])
    return order["can_review"], order["my_rating"]


def _notices(client: TestClient, who: dict, kind: str) -> list[dict]:
    found = client.get("/api/v1/notifications", headers=who).json()["notifications"]
    return [notice for notice in found if notice["kind"] == kind]


@pytest.fixture
def moderator(client: TestClient, engine: Engine) -> dict[str, str]:
    signed_in = _sign_in(client, _WORKER)
    with Session(engine) as session:
        user_id = session.scalar(select(User.id).where(User.phone_e164 == _WORKER))
        session.add(
            UserPlatformRoleAssignment(
                user_id=user_id,
                role="moderator",
                granted_at=utc_now(),
                grant_source="operator_control_plane",
            )
        )
        session.commit()
    return signed_in


def test_only_a_received_order_is_reviewed_and_only_once(client: TestClient, shop) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)
    assert _seen(client, buyer, order_id) == (False, None)
    assert _review(client, buyer, order_id).json()["code"] == "order_not_received"
    client.post(_decision_url(order_id, "acceptance"), headers=owner)
    assert _review(client, buyer, order_id).status_code == 409
    client.post(
        _decision_url(order_id, "fulfillment"),
        headers=owner,
        json={"fulfillment_status": "fulfilled"},
    )
    assert _seen(client, buyer, order_id) == (True, None)

    assert _review(client, owner, order_id).status_code == 404
    for wrong in (0, 6, 4.5, "5", True, None):
        assert _review(client, buyer, order_id, wrong).status_code == 422
    assert _review(client, buyer, order_id, 5, "a" * 1001).status_code == 422
    assert _review(client, buyer, order_id, 5, "a\x00b").status_code == 422

    saved = _review(client, buyer, order_id, 4, "  Non issiq edi  ")
    assert saved.status_code == 201, saved.text
    assert (saved.json()["rating"], saved.json()["text"]) == (4, "Non issiq edi")
    assert _review(client, buyer, order_id).json()["code"] == "already_reviewed"
    assert _seen(client, buyer, order_id) == (False, 4)
    [notice] = _notices(client, owner, "review_received")
    assert notice["order_id"] == order_id


def test_everyone_sees_reviews_but_not_who_wrote_them(client: TestClient, shop) -> None:
    owner, buyer, _, _ = shop
    empty = client.get(_PUBLIC).json()
    assert empty == {"summary": {"count": 0, "average": None}, "reviews": []}
    for rating, text in ((5, "Zo'r"), (4, " "), (4, None)):
        assert _review(client, buyer, _received(client, owner, buyer), rating, text).is_success
    shown = client.get(_PUBLIC).json()
    assert shown["summary"] == {"count": 3, "average": 4.3}
    assert [r["text"] for r in shown["reviews"]] == [None, None, "Zo'r"]
    assert set(shown["reviews"][0]) == {
        "review_id",
        "rating",
        "text",
        "created_at",
        "reply_text",
        "replied_at",
    }
    page = client.get(_PUBLIC, params={"limit": 1, "offset": 2}).json()
    assert page["reviews"] == shown["reviews"][2:]
    assert client.get("/api/v1/catalog/businesses/nobody/reviews").status_code == 404


def test_the_owner_cannot_review_their_own_shop(client: TestClient, shop) -> None:
    owner, _, _, _ = shop
    order_id = _received(client, owner, owner)
    assert _review(client, owner, order_id).json()["code"] == "own_business"


def test_the_shop_answers_and_the_buyer_hears_once(client: TestClient, shop) -> None:
    owner, buyer, base, _ = shop
    review_id = _review(client, buyer, _received(client, owner, buyer), 2).json()["review_id"]
    url = f"{base}/reviews/{review_id}/reply"
    assert client.post(url, headers=buyer, json={"text": "x"}).status_code == 404
    assert client.post(url, headers=owner, json={"text": "  "}).status_code == 422
    unknown = f"{base}/reviews/{uuid.uuid4()}/reply"
    assert client.post(unknown, headers=owner, json={"text": "x"}).status_code == 404
    for text in ("Uzr so'raymiz", "Uzr, tuzatdik"):
        answered = client.post(url, headers=owner, json={"text": text})
        assert answered.status_code == 200, answered.text
    [public] = client.get(_PUBLIC).json()["reviews"]
    assert public["reply_text"] == "Uzr, tuzatdik" and public["replied_at"]
    assert len(_notices(client, buyer, "review_replied")) == 1
    [mine] = client.get(f"{base}/reviews", headers=owner).json()["reviews"]
    assert (mine["status"], mine["review_id"]) == ("published", review_id)
    assert client.get(f"{base}/reviews", headers=buyer).status_code == 404


def _report(client: TestClient, who: dict, target_id: str, kind: str = "review", **body):
    return client.post(
        "/api/v1/reports",
        headers=who,
        json={"target_kind": kind, "target_id": target_id, "reason_code": "abuse", **body},
    )


def test_a_hidden_review_leaves_the_shop_page_and_the_rating(
    client: TestClient, shop, moderator
) -> None:
    owner, buyer, base, _ = shop
    bad = _review(client, buyer, _received(client, owner, buyer), 1, "So'kinish").json()
    _review(client, buyer, _received(client, owner, buyer), 5)
    first = _report(client, owner, bad["review_id"], text="Haqorat")
    assert first.status_code == 200, first.text
    assert _report(client, owner, bad["review_id"]).json() == first.json()

    [queued] = client.get("/api/v1/internal/reports", headers=moderator).json()["reports"]
    assert (queued["text"], queued["review"]["text"]) == ("Haqorat", "So'kinish")
    assert queued["business_title"]
    assert "reporter" not in str(queued)

    hide = f"/api/v1/internal/reviews/{bad['review_id']}/hide"
    assert client.post(hide, headers=owner, json={"reason_code": "abuse"}).status_code == 403
    assert client.post(hide, headers=moderator, json={}).status_code == 422
    for _ in range(2):
        hidden = client.post(hide, headers=moderator, json={"reason_code": "abuse", "note": "ok"})
        assert hidden.json()["status"] == "hidden"
    assert client.get(_PUBLIC).json()["summary"] == {"count": 1, "average": 5.0}
    mine = client.get(f"{base}/reviews", headers=owner).json()["reviews"]
    assert [row["status"] for row in mine] == ["published", "hidden"]
    assert _report(client, buyer, bad["review_id"]).status_code == 404
    assert client.get("/api/v1/internal/reports", headers=moderator).json()["reports"] == []
    decided = client.get("/api/v1/internal/reports?status=resolved", headers=moderator).json()
    assert [row["report_id"] for row in decided["reports"]] == [first.json()["report_id"]]

    restore = hide.replace("/hide", "/restore")
    client.post(restore, headers=moderator, json={"reason_code": "other"})
    assert client.get(_PUBLIC).json()["summary"]["count"] == 2
    events = client.get("/api/v1/internal/audit-events", headers=moderator).json()["events"]
    assert sorted(event["action"] for event in events) == [
        "report_resolved",
        "review_hidden",
        "review_restored",
    ]
    [hiding] = [event for event in events if event["action"] == "review_hidden"]
    assert (hiding["reason_code"], hiding["note"]) == ("abuse", "ok")
    assert (hiding["before"], hiding["after"]) == ({"status": "published"}, {"status": "hidden"})


def test_reports_about_a_shop_are_decided_once(client: TestClient, shop, moderator) -> None:
    _, buyer, _, _ = shop
    assert _report(client, buyer, "nobody", "business").status_code == 404
    assert _report(client, buyer, "nobody").status_code == 404
    report_id = _report(client, buyer, _SHOP, "business").json()["report_id"]
    url = f"/api/v1/internal/reports/{report_id}/decision"

    def decide(who: dict, status: str):
        return client.post(url, headers=who, json={"status": status, "reason_code": "other"})

    assert decide(buyer, "dismissed").status_code == 403
    assert decide(moderator, "open").status_code == 422
    assert decide(moderator, "dismissed").json()["status"] == "dismissed"
    assert decide(moderator, "resolved").status_code == 409
    # Settled, so the same person may report it again.
    assert _report(client, buyer, _SHOP, "business").json()["report_id"] != report_id


def test_one_person_cannot_flood_the_queue(
    client: TestClient, shop, monkeypatch: pytest.MonkeyPatch
) -> None:
    owner, buyer, _, _ = shop
    monkeypatch.setattr("app.services.trust.moderation.REPORTS_PER_DAY_MAX", 1)
    review_id = _review(client, buyer, _received(client, owner, buyer)).json()["review_id"]
    assert _report(client, buyer, _SHOP, "business").status_code == 200
    assert _report(client, buyer, _SHOP, "business").status_code == 200
    assert _report(client, buyer, review_id).status_code == 429


def test_moderation_needs_the_role(client: TestClient, engine: Engine, shop) -> None:
    owner, _, _, _ = shop
    for path in ("reports", "audit-events"):
        assert client.get(f"/api/v1/internal/{path}").status_code == 401
        assert client.get(f"/api/v1/internal/{path}", headers=owner).status_code == 403
    with Session(engine) as session:
        assert session.scalars(select(Review)).all() == []
    assert trust.REPORTS_PER_DAY_MAX == 20


def test_a_deleted_account_leaves_only_the_stars(
    client: TestClient, engine: Engine, shop
) -> None:
    owner, buyer, _, _ = shop
    _review(client, buyer, _received(client, owner, buyer), 3, "Men Olim, 901234567")
    _report(client, buyer, _SHOP, "business", text="Men Olim")
    deleted = client.delete("/api/v1/me", headers=buyer)
    assert deleted.is_success, deleted.text
    shown = client.get(_PUBLIC).json()
    assert shown["summary"] == {"count": 1, "average": 3.0}
    assert shown["reviews"][0]["text"] is None
    with Session(engine) as session:
        assert session.scalars(select(Report.text)).all() == [None]
