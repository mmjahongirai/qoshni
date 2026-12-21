"""Businesses, branches and opening hours over the HTTP API."""

from __future__ import annotations

from collections.abc import Generator
from datetime import UTC, datetime, timedelta
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, func, select, update
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import get_settings
from app.core.database import get_db
from app.db.base import Base
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import Business
from app.domain.business_profile import BUSINESS_BRANCHES_MAX
from app.main import create_app
from app.services.demo_catalog.seed import demo_application_id, seed_demo_catalog

_BUYER = "+998900000001"
_OWNER = "+998900000002"
_CODE = "112358"
_MARKET = "baraka-market"
_CAFE = "samarkand-cafe"


@pytest.fixture
def engine(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    url = f"sqlite:///{(tmp_path / 'business_profile.db').as_posix()}"
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", "i" * 32)
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_PHONES", f"{_BUYER},{_OWNER}")
    monkeypatch.setenv("QOSHNI_AUTH_TEST_OTP_CODE", _CODE)
    monkeypatch.setenv("QOSHNI_CONSUMER_CATALOG_ENABLED", "true")
    get_settings.cache_clear()
    engine = create_engine(url, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    with Session(engine) as session:
        seed_demo_catalog(
            session,
            owner_phone_e164=_OWNER,
            opening_stock=10,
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


def _business_id(client: TestClient, headers: dict[str, str], key: str = _MARKET) -> str:
    response = client.get("/api/v1/business/mine", headers=headers)
    assert response.status_code == 200, response.text
    application_id = str(demo_application_id(key))
    for business in response.json()["businesses"]:
        if business["application_id"] == application_id:
            return business["business_id"]
    raise AssertionError(f"no business for {key}")


_BRANCH = {
    "name": "Chilonzor filiali",
    "city": "Toshkent",
    "address_text": "Chilonzor 9-kvartal, 12-uy",
    "landmark": "Metro yonida",
    "phone": "+998 90 123-45-67",
    "latitude": 41.2995,
    "longitude": 69.2401,
}


def _week(opens: str = "09:00", closes: str = "18:00") -> list[dict]:
    return [
        {"weekday": day, "is_closed": False, "opens_at": opens, "closes_at": closes}
        for day in range(1, 7)
    ] + [{"weekday": 7, "is_closed": True}]


def _create_branch(client: TestClient, headers: dict[str, str], business_id: str, **overrides):
    response = client.post(
        f"/api/v1/business/{business_id}/branches",
        json=_BRANCH | overrides,
        headers=headers,
    )
    assert response.status_code == 201, response.text
    return response.json()


def test_requires_sign_in(client: TestClient) -> None:
    assert client.get("/api/v1/business/mine").status_code == 401


def test_owner_gets_one_business_per_verified_application(
    client: TestClient, engine: Engine
) -> None:
    headers = _sign_in(client, _OWNER)
    first = client.get("/api/v1/business/mine", headers=headers).json()["businesses"]
    second = client.get("/api/v1/business/mine", headers=headers).json()["businesses"]

    assert first == second
    assert {item["application_id"] for item in first} >= {
        str(demo_application_id(_MARKET)),
        str(demo_application_id(_CAFE)),
    }
    market = next(b for b in first if b["application_id"] == str(demo_application_id(_MARKET)))
    assert market["status"] == "active"
    assert market["category"] == "groceries"
    assert market["branch_count"] == 0
    with Session(engine) as session:
        assert session.scalar(select(func.count()).select_from(Business)) == len(first)


def test_buyer_has_no_business_and_cannot_read_anothers(client: TestClient) -> None:
    owner = _sign_in(client, _OWNER)
    business_id = _business_id(client, owner)
    branch = _create_branch(client, owner, business_id)
    buyer = _sign_in(client, _BUYER)

    assert client.get("/api/v1/business/mine", headers=buyer).json() == {"businesses": []}
    for method, path, body in (
        ("get", f"/api/v1/business/{business_id}", None),
        ("get", f"/api/v1/business/{business_id}/branches", None),
        ("post", f"/api/v1/business/{business_id}/branches", _BRANCH),
        ("patch", f"/api/v1/business/{business_id}/branches/{branch['branch_id']}", {"name": "X"}),
        (
            "put",
            f"/api/v1/business/{business_id}/branches/{branch['branch_id']}/hours",
            {"weekly": _week()},
        ),
    ):
        response = client.request(method, path, json=body, headers=buyer)
        assert response.status_code == 404, (method, path, response.text)
        assert response.json()["code"] == "business_not_found"

    unchanged = client.get(f"/api/v1/business/{business_id}/branches", headers=owner).json()
    assert [b["name"] for b in unchanged["branches"]] == [_BRANCH["name"]]


def test_create_and_list_branch(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)

    created = _create_branch(client, headers, business_id)

    assert created["phone"] == "+998901234567"
    assert created["status"] == "active"
    assert created["timezone"] == "Asia/Tashkent"
    assert created["is_open_now"] is None
    assert created["weekly_hours"] == []
    detail = client.get(f"/api/v1/business/{business_id}", headers=headers).json()
    assert detail["branch_count"] == 1
    assert detail["branches"][0]["branch_id"] == created["branch_id"]


@pytest.mark.parametrize(
    "overrides",
    [
        {"name": "   "},
        {"phone": "12345"},
        {"latitude": 41.3, "longitude": None},
        {"latitude": 95.0},
        {"status": "deleted"},
        {"unknown": "field"},
    ],
)
def test_create_branch_rejects_bad_input(client: TestClient, overrides: dict) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)

    response = client.post(
        f"/api/v1/business/{business_id}/branches",
        json=_BRANCH | overrides,
        headers=headers,
    )

    assert response.status_code == 422, response.text


def test_patch_changes_only_sent_fields(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    branch = _create_branch(client, headers, business_id)
    url = f"/api/v1/business/{business_id}/branches/{branch['branch_id']}"

    response = client.patch(
        url,
        json={"name": "Yunusobod", "landmark": None, "status": "temporarily_closed"},
        headers=headers,
    )

    assert response.status_code == 200, response.text
    body = response.json()
    assert body["name"] == "Yunusobod"
    assert body["landmark"] is None
    assert body["status"] == "temporarily_closed"
    assert body["is_open_now"] is False
    assert body["city"] == _BRANCH["city"]
    assert body["phone"] == "+998901234567"
    for bad in ({"name": None}, {"latitude": 41.0}, {"status": None}):
        assert client.patch(url, json=bad, headers=headers).status_code == 422, bad


def test_put_hours_replaces_week_and_exceptions(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    branch = _create_branch(client, headers, business_id)
    url = f"/api/v1/business/{business_id}/branches/{branch['branch_id']}/hours"
    tomorrow = (datetime.now(UTC) + timedelta(hours=5) + timedelta(days=1)).date()

    first = client.put(
        url,
        json={
            "weekly": _week(),
            "exceptions": [{"day": tomorrow.isoformat(), "is_closed": True, "note": " Bayram "}],
        },
        headers=headers,
    )
    assert first.status_code == 200, first.text
    body = first.json()
    assert [day["weekday"] for day in body["weekly_hours"]] == list(range(1, 8))
    assert body["weekly_hours"][0] == {
        "weekday": 1,
        "is_closed": False,
        "opens_at": "09:00",
        "closes_at": "18:00",
    }
    assert body["weekly_hours"][6]["is_closed"] is True
    assert body["hour_exceptions"] == [
        {"day": tomorrow.isoformat(), "is_closed": True, "opens_at": None, "closes_at": None, "note": "Bayram"}
    ]
    assert body["is_open_now"] in (True, False)

    second = client.put(url, json={"weekly": _week("10:00", "02:00")}, headers=headers)
    assert second.status_code == 200, second.text
    assert second.json()["hour_exceptions"] == []
    assert second.json()["weekly_hours"][0]["closes_at"] == "02:00"


@pytest.mark.parametrize(
    "body",
    [
        {"weekly": _week()[:6]},
        {"weekly": _week()[:6] + [_week()[0]]},
        {"weekly": [{"weekday": 1, "is_closed": False, "opens_at": "09:00"}] + _week()[1:]},
        {"weekly": [{"weekday": 1, "is_closed": True, "opens_at": "09:00"}] + _week()[1:]},
        {"weekly": [{"weekday": 1, "is_closed": False, "opens_at": "09:00", "closes_at": "09:00"}] + _week()[1:]},
        {"weekly": [{"weekday": 1, "is_closed": False, "opens_at": "24:00", "closes_at": "09:00"}] + _week()[1:]},
    ],
)
def test_put_hours_rejects_bad_week(client: TestClient, body: dict) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    branch = _create_branch(client, headers, business_id)

    response = client.put(
        f"/api/v1/business/{business_id}/branches/{branch['branch_id']}/hours",
        json=body,
        headers=headers,
    )

    assert response.status_code == 422, response.text


def test_put_hours_rejects_past_exception_day(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    branch = _create_branch(client, headers, business_id)
    last_week = (datetime.now(UTC) - timedelta(days=7)).date().isoformat()

    response = client.put(
        f"/api/v1/business/{business_id}/branches/{branch['branch_id']}/hours",
        json={"weekly": _week(), "exceptions": [{"day": last_week, "is_closed": True}]},
        headers=headers,
    )

    assert response.status_code == 422
    assert response.json()["code"] == "invalid_exception_day"


def test_branch_of_another_business_is_not_found(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    market = _business_id(client, headers, _MARKET)
    cafe = _business_id(client, headers, _CAFE)
    branch = _create_branch(client, headers, market)

    response = client.patch(
        f"/api/v1/business/{cafe}/branches/{branch['branch_id']}",
        json={"name": "X"},
        headers=headers,
    )

    assert response.status_code == 404
    assert response.json()["code"] == "branch_not_found"


def test_suspended_business_is_read_only(client: TestClient, engine: Engine) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    branch = _create_branch(client, headers, business_id)
    with Session(engine) as session:
        session.execute(
            update(BusinessOnboardingApplication)
            .where(BusinessOnboardingApplication.id == demo_application_id(_MARKET))
            .values(verification_status="suspended")
        )
        session.commit()

    detail = client.get(f"/api/v1/business/{business_id}", headers=headers)
    assert detail.status_code == 200
    assert detail.json()["status"] == "suspended"
    for method, path, body in (
        ("post", f"/api/v1/business/{business_id}/branches", _BRANCH),
        ("patch", f"/api/v1/business/{business_id}/branches/{branch['branch_id']}", {"name": "X"}),
        (
            "put",
            f"/api/v1/business/{business_id}/branches/{branch['branch_id']}/hours",
            {"weekly": _week()},
        ),
    ):
        response = client.request(method, path, json=body, headers=headers)
        assert response.status_code == 409, (method, response.text)
        assert response.json()["code"] == "business_not_active"


def test_branch_limit(client: TestClient) -> None:
    headers = _sign_in(client, _OWNER)
    business_id = _business_id(client, headers)
    for index in range(BUSINESS_BRANCHES_MAX):
        _create_branch(client, headers, business_id, name=f"Filial {index}")

    response = client.post(
        f"/api/v1/business/{business_id}/branches", json=_BRANCH, headers=headers
    )

    assert response.status_code == 409
    assert response.json()["code"] == "branch_limit_reached"
