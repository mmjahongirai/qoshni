"""Demo catalog seed and consumer catalog read endpoint."""

from __future__ import annotations

from collections.abc import Generator
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, func, select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.api.deps.auth import get_otp_delivery_provider
from app.core.config import get_settings
from app.core.database import get_db
from app.db.base import Base
from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.consumer_catalog import (
    ConsumerCatalogInventory,
    ConsumerCatalogInventoryEvent,
    ConsumerCatalogItem,
)
from app.db.models.identity import User
from app.jobs.seed_demo_catalog import main as seed_main
from app.main import create_app
from app.services.demo_catalog.seed import (
    DEFAULT_DEMO_OWNER_PHONE,
    DEMO_BUSINESSES,
    demo_application_id,
    demo_business_stable_id,
    seed_demo_catalog,
)
from tests.support.fake_otp_provider import FakeOtpProvider

_DIGEST_KEY = "t" * 32
_BUYER_PHONE = "+998901234588"
_OFFERING_COUNT = sum(len(b.offerings) for b in DEMO_BUSINESSES)


@pytest.fixture
def engine(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Generator[Engine, None, None]:
    url = f"sqlite:///{(tmp_path / 'demo_seed.db').as_posix()}"
    monkeypatch.delenv("DATABASE_URL", raising=False)
    monkeypatch.setenv("QOSHNI_DATABASE_URL", url)
    monkeypatch.setenv("QOSHNI_AUTH_SECRET_DIGEST_KEY", _DIGEST_KEY)
    monkeypatch.setenv("QOSHNI_CONSUMER_CATALOG_ENABLED", "true")
    get_settings.cache_clear()
    engine = create_engine(url, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    yield engine
    engine.dispose()
    get_settings.cache_clear()


@pytest.fixture
def seeded(engine: Engine) -> Engine:
    with Session(engine) as session:
        seed_demo_catalog(session)
        session.commit()
    return engine


def _client(engine: Engine, provider: FakeOtpProvider) -> TestClient:
    factory = sessionmaker(bind=engine, autoflush=False, autocommit=False)

    def override_db() -> Generator[Session, None, None]:
        session = factory()
        try:
            yield session
        finally:
            session.close()

    application = create_app()
    application.dependency_overrides[get_db] = override_db
    application.dependency_overrides[get_otp_delivery_provider] = lambda: provider
    return TestClient(application)


def _auth_headers(client: TestClient, provider: FakeOtpProvider) -> dict[str, str]:
    challenge = client.post("/api/v1/auth/otp/challenges", json={"phone": _BUYER_PHONE})
    assert challenge.status_code == 202, challenge.text
    verify = client.post(
        "/api/v1/auth/otp/verify",
        json={"challenge_id": challenge.json()["challenge_id"], "code": provider.last_code},
    )
    assert verify.status_code == 200, verify.text
    return {"Authorization": f"Bearer {verify.json()['access_token']}"}


def _count(session: Session, model: type) -> int:
    return session.scalar(select(func.count()).select_from(model)) or 0


def test_seed_creates_verified_businesses_offerings_and_stock(seeded: Engine) -> None:
    with Session(seeded) as session:
        applications = session.scalars(select(BusinessOnboardingApplication)).all()
        assert len(applications) == len(DEMO_BUSINESSES)
        assert all(a.verification_status == "verified" for a in applications)
        assert all((a.trade_display_name or "").startswith("Namuna") for a in applications)
        owner = session.scalar(select(User).where(User.phone_e164 == DEFAULT_DEMO_OWNER_PHONE))
        assert owner is not None
        assert {a.owner_user_id for a in applications} == {owner.id}
        assert _count(session, ConsumerCatalogItem) == _OFFERING_COUNT
        balances = session.scalars(select(ConsumerCatalogInventory)).all()
        assert len(balances) == _OFFERING_COUNT
        assert all(b.quantity_on_hand == 100 and b.reserved_quantity == 0 for b in balances)
        assert _count(session, ConsumerCatalogInventoryEvent) == _OFFERING_COUNT


def test_seed_is_idempotent_and_keeps_existing_stock(seeded: Engine) -> None:
    bread_app = demo_application_id("baraka-market")
    with Session(seeded) as session:
        bread = session.scalar(
            select(ConsumerCatalogItem).where(
                ConsumerCatalogItem.business_application_id == bread_app,
                ConsumerCatalogItem.catalog_item_stable_id == "baraka-fresh-bread",
            )
        )
        session.get(ConsumerCatalogInventory, bread.id).quantity_on_hand = 7
        session.commit()

        report = seed_demo_catalog(session)
        session.commit()

        assert report.businesses_created == 0
        assert report.businesses_updated == len(DEMO_BUSINESSES)
        assert report.offerings_created == 0
        assert report.stock_opened == 0
        assert _count(session, BusinessOnboardingApplication) == len(DEMO_BUSINESSES)
        assert _count(session, ConsumerCatalogItem) == _OFFERING_COUNT
        assert session.get(ConsumerCatalogInventory, bread.id).quantity_on_hand == 7


def test_catalog_endpoint_lists_offerings_with_availability(seeded: Engine) -> None:
    provider = FakeOtpProvider()
    client = _client(seeded, provider)
    headers = _auth_headers(client, provider)

    response = client.get(
        f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/items",
        headers=headers,
    )

    assert response.status_code == 200, response.text
    body = response.json()
    assert body["business_title"] == "Namuna — Baraka Market"
    assert body["service_category"] == "groceries"
    items = {i["catalog_item_stable_id"]: i for i in body["items"]}
    assert set(items) == {"baraka-fresh-bread", "baraka-daily-basket"}
    assert items["baraka-fresh-bread"]["unit_price_minor"] == 8000
    assert items["baraka-fresh-bread"]["available_quantity"] == 100
    assert items["baraka-fresh-bread"]["offering_kind"] == "product"


def test_catalog_endpoint_hides_inactive_items_and_unknown_businesses(seeded: Engine) -> None:
    with Session(seeded) as session:
        item = session.scalar(
            select(ConsumerCatalogItem).where(ConsumerCatalogItem.catalog_item_stable_id == "baraka-daily-basket")
        )
        item.status = "inactive"
        session.commit()
    provider = FakeOtpProvider()
    client = _client(seeded, provider)
    headers = _auth_headers(client, provider)

    listed = client.get(
        f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/items",
        headers=headers,
    )
    assert [i["catalog_item_stable_id"] for i in listed.json()["items"]] == ["baraka-fresh-bread"]

    for stable_id in ("baraka-market", "business:onboarding:00000000-0000-0000-0000-000000000000"):
        missing = client.get(f"/api/v1/catalog/businesses/{stable_id}/items", headers=headers)
        assert missing.status_code == 404
        assert missing.json()["code"] == "business_not_found"


def test_catalog_endpoint_requires_auth_and_enabled_catalog(
    seeded: Engine,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    provider = FakeOtpProvider()
    client = _client(seeded, provider)
    path = f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/items"

    assert client.get(path).status_code == 401

    headers = _auth_headers(client, provider)
    monkeypatch.setenv("QOSHNI_CONSUMER_CATALOG_ENABLED", "false")
    get_settings.cache_clear()
    disabled = client.get(path, headers=headers)
    assert disabled.status_code == 503
    assert disabled.json()["code"] == "authoritative_catalog_unavailable"


def test_seeded_businesses_are_searchable_and_quotable(seeded: Engine) -> None:
    provider = FakeOtpProvider()
    client = _client(seeded, provider)
    headers = _auth_headers(client, provider)

    search = client.post("/api/v1/search/discovery", json={"query": "Baraka"}, headers=headers)
    assert search.status_code == 200, search.text
    assert demo_business_stable_id("baraka-market") in [i["stable_id"] for i in search.json()["items"]]

    quote = client.post(
        "/api/v1/checkout/quotes",
        json={
            "fulfillment_type": "pickup",
            "lines": [
                {
                    "business_stable_id": demo_business_stable_id("baraka-market"),
                    "catalog_item_stable_id": "baraka-fresh-bread",
                    "quantity": 2,
                }
            ],
        },
        headers=headers,
    )
    assert quote.status_code == 200, quote.text


def test_cli_refuses_without_confirmation(seeded: Engine, capsys: pytest.CaptureFixture[str]) -> None:
    assert seed_main([]) == 2
    assert seed_main(["--yes-demo-data", "--owner-phone", "998900000002"]) == 2
    assert seed_main(["--yes-demo-data", "--opening-stock", "-1"]) == 2


def test_cli_seeds_configured_database(engine: Engine, capsys: pytest.CaptureFixture[str]) -> None:
    assert seed_main(["--yes-demo-data"]) == 0
    assert '"businesses_created": 9' in capsys.readouterr().out
    with Session(engine) as session:
        assert _count(session, ConsumerCatalogItem) == _OFFERING_COUNT


def test_flutter_bridge_ids_match_seed() -> None:
    """lib/features/checkout/data/demo_catalog_backend_ids.dart must match the seed."""
    import re

    dart = (
        Path(__file__).resolve().parents[2]
        / "lib/features/checkout/data/demo_catalog_backend_ids.dart"
    ).read_text(encoding="utf-8")
    pairs = dict(re.findall(r"MockBusinessId\.(\w+):\s*'(business:onboarding:[0-9a-f-]+)'", dart))

    def camel(key: str) -> str:
        head, *rest = key.split("-")
        return head + "".join(part.capitalize() for part in rest)

    expected = {camel(b.key): demo_business_stable_id(b.key) for b in DEMO_BUSINESSES}
    assert pairs == expected
