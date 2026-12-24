"""Support tickets and the lookups of support staff."""

from __future__ import annotations

import uuid

import pytest
from alembic import command
from fastapi.testclient import TestClient
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.identity import User
from app.db.models.platform_roles import UserPlatformRoleAssignment
from app.db.models.support import SupportTicket
from app.services.auth.time_utils import utc_now
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _OWNER,
    _WORKER,
    _place_bread_order,
    _sign_in,
    client,
    engine,
)
from tests.test_business_staff_migration import (  # noqa: F401 (fixtures)
    _named_checks,
    _orm_checks,
    alembic_config,
    sqlite_url,
)
from tests.test_trade_rules import shop  # noqa: F401

_TICKETS = "/api/v1/support/tickets"
_STAFF = "/api/v1/internal"


@pytest.fixture
def staff(client: TestClient, engine: Engine) -> dict[str, str]:
    signed_in = _sign_in(client, _WORKER)
    with Session(engine) as session:
        session.add(
            UserPlatformRoleAssignment(
                user_id=session.scalar(select(User.id).where(User.phone_e164 == _WORKER)),
                role="support",
                granted_at=utc_now(),
                grant_source="operator_control_plane",
            )
        )
        session.commit()
    return signed_in


def _ask(client: TestClient, who: dict, text: str = "Buyurtmam qani?", **body):
    return client.post(_TICKETS, headers=who, json={"category": "order", "text": text, **body})


def test_a_question_is_answered_and_the_person_hears_once(
    client: TestClient, shop, staff
) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)
    asked = _ask(client, buyer, "  Buyurtmam qani?  ", order_id=order_id)
    assert asked.status_code == 201, asked.text
    ticket = asked.json()
    assert (ticket["text"], ticket["status"], ticket["order_id"]) == (
        "Buyurtmam qani?",
        "open",
        order_id,
    )
    assert client.get(_TICKETS, headers=owner).json() == {"tickets": []}

    [queued] = client.get(f"{_STAFF}/support/tickets", headers=staff).json()["tickets"]
    assert queued["ticket_id"] == ticket["ticket_id"]
    url = f"{_STAFF}/support/tickets/{ticket['ticket_id']}/answer"
    assert client.post(url, headers=buyer, json={"text": "x"}).status_code == 403
    assert client.post(url, headers=staff, json={"text": " "}).status_code == 422
    missing = url.replace(ticket["ticket_id"], str(uuid.uuid4()))
    assert client.post(missing, headers=staff, json={"text": "x"}).status_code == 404
    for text in ("Yo'lda", "Yo'lda, 10 daqiqa"):
        assert client.post(url, headers=staff, json={"text": text}).status_code == 200

    [mine] = client.get(_TICKETS, headers=buyer).json()["tickets"]
    assert (mine["status"], mine["answer_text"]) == ("answered", "Yo'lda, 10 daqiqa")
    assert "user_id" not in mine
    notices = client.get("/api/v1/notifications", headers=buyer).json()["notifications"]
    assert [n["kind"] for n in notices].count("support_answered") == 1
    assert client.get(f"{_STAFF}/support/tickets", headers=staff).json()["tickets"] == []


def test_questions_are_checked_and_limited(
    client: TestClient, shop, monkeypatch: pytest.MonkeyPatch
) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)
    assert _ask(client, owner, order_id=order_id).status_code == 404
    for text in ("", "  ", "a" * 2001, "a\x00b"):
        assert _ask(client, buyer, text).status_code == 422
    assert client.post(_TICKETS, json={"category": "order", "text": "x"}).status_code == 401
    monkeypatch.setattr("app.services.platform_admin.support.TICKETS_PER_DAY_MAX", 1)
    assert _ask(client, buyer).status_code == 201
    assert _ask(client, buyer).status_code == 429


def test_staff_find_a_person_only_by_whole_phone_and_it_is_recorded(
    client: TestClient, engine: Engine, shop, staff
) -> None:
    _, buyer, _, _ = shop
    _place_bread_order(client, buyer)

    def search(who: dict, phone: str, reason: str | None = "support_request"):
        return client.post(
            f"{_STAFF}/users/search", headers=who, json={"phone": phone, "reason_code": reason}
        )

    assert search(buyer, _OWNER).status_code == 403
    assert search(staff, _BUYER, None).status_code == 422
    assert search(staff, _BUYER[:7]).status_code == 422
    assert search(staff, "+998000000000").status_code == 404
    found = search(staff, _BUYER).json()
    assert (found["phone"], found["order_count"], found["businesses"]) == (_BUYER, 1, [])
    assert search(staff, _OWNER).json()["businesses"]
    with Session(engine) as session:
        from app.db.models.trust import AdminAuditEvent

        events = session.scalars(select(AdminAuditEvent)).all()
        assert [event.action for event in events] == ["user_looked_up"] * 2
        assert str(found["user_id"]) in {str(event.target_id) for event in events}
        assert _BUYER not in str([(event.before, event.after, event.note) for event in events])


def test_staff_look_at_orders_without_the_address(client: TestClient, shop, staff) -> None:
    owner, buyer, _, _ = shop
    order_id = _place_bread_order(client, buyer)

    def orders(**params) -> list[dict]:
        answer = client.get(f"{_STAFF}/orders", headers=staff, params=params)
        assert answer.status_code == 200, answer.text
        return answer.json()["orders"]

    [order] = orders(order_id=order_id)
    assert order["business_title"] and order["lines"][0]["quantity"]
    assert not {"delivery_address", "phone"} & set(order)
    assert orders(status="cancelled") == []
    assert len(orders(status="pending_acceptance", buyer_user_id=order["buyer_user_id"])) == 1

    title = order["business_title"]
    found = client.get(f"{_STAFF}/businesses", headers=staff, params={"name": title[2:].upper()})
    [business] = found.json()["businesses"]
    assert business["title"] == title
    assert len(orders(application_id=business["application_id"])) == 1
    assert orders(application_id=str(uuid.uuid4())) == []
    wildcard = client.get(f"{_STAFF}/businesses", headers=staff, params={"name": "%%"})
    assert wildcard.json()["businesses"] == []


def test_each_role_opens_only_its_own_doors(client: TestClient, shop, staff) -> None:
    owner, _, _, _ = shop
    roles = "/api/v1/me/platform-roles"
    assert client.get(roles).status_code == 401
    assert client.get(roles, headers=owner).json() == {"roles": []}
    assert client.get(roles, headers=staff).json() == {"roles": ["support"]}
    for path in ("support/tickets", "orders", "businesses?name=ab"):
        assert client.get(f"{_STAFF}/{path}").status_code == 401
        assert client.get(f"{_STAFF}/{path}", headers=owner).status_code == 403
    for path in ("reports", "audit-events", "business/onboarding/applications"):
        assert client.get(f"{_STAFF}/{path}", headers=staff).status_code == 403


def test_a_deleted_account_takes_its_questions_along(
    client: TestClient, engine: Engine, shop
) -> None:
    _, buyer, _, _ = shop
    _ask(client, buyer)
    assert client.delete("/api/v1/me", headers=buyer).status_code == 204
    with Session(engine) as session:
        assert session.scalars(select(SupportTicket)).all() == []


def test_migration_matches_the_models_both_ways(alembic_config, sqlite_url: str) -> None:
    from sqlalchemy import create_engine, inspect

    from app.db.base import Base

    database = create_engine(sqlite_url)
    changed = ("user_notifications", "user_platform_role_assignments", "admin_audit_events")
    command.upgrade(alembic_config, "b0a1f0300001")
    before = {table: _named_checks(database, table) for table in changed}
    command.upgrade(alembic_config, "head")
    model = Base.metadata.tables["support_tickets"]
    inspector = inspect(database)
    assert {c["name"] for c in inspector.get_columns("support_tickets")} == set(model.columns.keys())
    assert {i["name"] for i in inspector.get_indexes("support_tickets")} == {
        index.name for index in model.indexes
    }
    for table in ("support_tickets", *changed):
        assert _named_checks(database, table) == _orm_checks(table), table
    command.downgrade(alembic_config, "b0a1f0300001")
    assert not inspect(database).has_table("support_tickets")
    assert {table: _named_checks(database, table) for table in changed} == before
    database.dispose()
