"""The public list of shops a buyer can order from."""

from __future__ import annotations

import uuid
from datetime import UTC, datetime
from pathlib import Path

from fastapi.testclient import TestClient
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.business_onboarding import BusinessOnboardingApplication
from app.db.models.business_profile import BusinessBranch
from app.db.models.consumer_catalog import ConsumerCatalogItem
from app.db.models.consumer_orders import ConsumerOrder
from app.db.models.trust import Review
from app.domain.business_onboarding import VerificationStatus
from app.domain.consumer_catalog import ConsumerCatalogItemStatus
from app.services.demo_catalog.seed import demo_application_id, demo_business_stable_id
from tests.test_branch_ordering import _MONDAY_LATE, _MONDAY_NOON, _nine_to_six, at  # noqa: F401
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BUYER,
    _OWNER,
    _branch,
    _business_id,
    _place_bread_order,
    _sign_in,
    client,
    engine,
)
from tests.test_catalog_media import _photo, _upload, files  # noqa: F401
from tests.test_trade_rules import _bread

_SHOPS = "/api/v1/catalog/businesses"
_MARKET = demo_business_stable_id("baraka-market")
_CAFE = demo_business_stable_id("samarkand-cafe")
_PHARMACY = demo_business_stable_id("shifo-plus")


def _found(client: TestClient, **params) -> list[dict]:  # noqa: F811
    response = client.get(_SHOPS, params=params)
    assert response.status_code == 200, response.text
    return response.json()["businesses"]


def _ids(client: TestClient, **params) -> list[str]:  # noqa: F811
    return [shop["business_stable_id"] for shop in _found(client, **params)]


def test_anyone_sees_verified_shops_with_something_to_sell(
    client: TestClient,  # noqa: F811
    engine: Engine,  # noqa: F811
) -> None:
    # Nine sample businesses, and the pharmacy is not one a buyer sees.
    assert len(_ids(client)) == 8
    assert _PHARMACY not in _ids(client)
    [market] = _found(client, category="groceries")
    assert market["business_stable_id"] == _MARKET
    assert market["title"] == "Namuna — Baraka Market"
    assert market["item_count"] == 2
    assert market["accepts_orders"] is True
    assert market["branch_count"] == 0
    assert market["average_rating"] is None and market["cover"] is None

    with Session(engine) as session:
        cafe = session.get(BusinessOnboardingApplication, demo_application_id("samarkand-cafe"))
        cafe.verification_status = VerificationStatus.SUSPENDED.value
        for item in session.scalars(
            select(ConsumerCatalogItem).where(
                ConsumerCatalogItem.business_application_id == demo_application_id("baraka-market")
            )
        ):
            item.status = ConsumerCatalogItemStatus.INACTIVE.value
        session.commit()
    left = _ids(client)
    assert len(left) == 6
    assert _MARKET not in left and _CAFE not in left


def test_a_pharmacy_cannot_be_opened_or_browsed(client: TestClient) -> None:  # noqa: F811
    assert client.get(f"{_SHOPS}/{_PHARMACY}/items").status_code == 404
    assert client.get(f"{_SHOPS}/{_PHARMACY}/branches").status_code == 404
    assert _ids(client, category="pharmacy") == []
    slugs = [c["slug"] for c in client.get("/api/v1/catalog/categories").json()["categories"]]
    assert "pharmacy" not in slugs


def test_items_and_branches_open_without_signing_in(client: TestClient) -> None:  # noqa: F811
    assert client.get(f"{_SHOPS}/{_MARKET}/items").status_code == 200
    assert client.get(f"{_SHOPS}/{_MARKET}/branches").status_code == 200


def test_search_covers_shop_and_item_names(
    client: TestClient,  # noqa: F811
    engine: Engine,  # noqa: F811
) -> None:
    assert _ids(client, q="  baraka ") == [_MARKET]
    [cafe] = _found(client, q="PALOV")
    assert cafe["business_stable_id"] == _CAFE
    assert cafe["matched_items"] == ["Namuna — uy palovi"]
    # The apostrophe is typed in many ways, or left out.
    expected = [demo_business_stable_id("sample-pipe-fix")]
    for spelling in ("o'rnatish", "o‘rnatish", "oʻrnatish", "ornatish"):
        assert _ids(client, q=spelling) == expected
    # Wildcards are plain characters.
    assert _ids(client, q="%") == []
    assert _ids(client, q="_") == []
    # A shop named like the query comes before one that only sells it.
    with Session(engine) as session:
        session.get(
            BusinessOnboardingApplication, demo_application_id("sample-style-shop")
        ).trade_display_name = "Palov uyi"
        session.commit()
    assert _ids(client, q="palov") == [demo_business_stable_id("sample-style-shop"), _CAFE]


def test_nearest_shop_comes_first(client: TestClient, engine: Engine) -> None:  # noqa: F811
    owner = _sign_in(client, _OWNER)
    far = _branch(client, owner, _business_id(client, owner), "Uzoq")
    near = _branch(client, owner, _business_id(client, owner), "Yaqin")
    cafe = _branch(client, owner, _business_id(client, owner, "samarkand-cafe"), "Kafe")
    with Session(engine) as session:
        for branch_id, latitude in ((far, 41.50), (near, 41.32), (cafe, 41.31)):
            row = session.get(BusinessBranch, uuid.UUID(branch_id))
            row.latitude, row.longitude = latitude, 69.28
        session.commit()
    shops = _found(client, latitude=41.30, longitude=69.28)
    assert [s["business_stable_id"] for s in shops[:2]] == [_CAFE, _MARKET]
    # About 111 m for every 0.001 degree; the market is measured from "Yaqin".
    assert abs(shops[0]["distance_m"] - 1112) < 5
    assert abs(shops[1]["distance_m"] - 2224) < 5
    assert shops[1]["latitude"] == 41.32
    # Shops with no place on the map still follow.
    assert len(shops) == 8 and shops[2]["distance_m"] is None


def test_closed_shop_says_when_it_opens(client: TestClient, at) -> None:  # noqa: F811
    owner = _sign_in(client, _OWNER)
    market = _business_id(client, owner)
    _nine_to_six(client, owner, market, _branch(client, owner, market, "Chilonzor"))
    at(_MONDAY_NOON)
    [shop] = _found(client, category="groceries")
    assert (shop["accepts_orders"], shop["next_open_time"]) == (True, None)
    assert (shop["city"], shop["address_text"]) == ("Toshkent", "Chilonzor 9")
    at(_MONDAY_LATE)
    [shop] = _found(client, category="groceries")
    assert shop["accepts_orders"] is False
    assert (shop["next_open_time"], shop["next_open_in_days"]) == ("09:00", 1)


def test_rating_and_cover_photo(
    client: TestClient,  # noqa: F811
    engine: Engine,  # noqa: F811
    files: Path,  # noqa: F811
) -> None:
    owner, buyer = _sign_in(client, _OWNER), _sign_in(client, _BUYER)
    image = _upload(client, owner, _bread(client, owner), _photo()).json()["images"][0]
    for rating, status in ((4, "published"), (1, "hidden")):
        order_id = uuid.UUID(_place_bread_order(client, buyer))
        with Session(engine) as session:
            order = session.get(ConsumerOrder, order_id)
            session.add(
                Review(
                    order_id=order.id,
                    author_user_id=order.buyer_user_id,
                    business_application_id=demo_application_id("baraka-market"),
                    rating=rating,
                    status=status,
                    created_at=datetime.now(UTC),
                )
            )
            session.commit()
    [shop] = _found(client, category="groceries")
    assert (shop["review_count"], shop["average_rating"]) == (1, 4.0)
    assert shop["cover"] == image


def test_pages_and_a_chosen_set(client: TestClient) -> None:  # noqa: F811
    everything = _ids(client)
    first = client.get(_SHOPS, params={"limit": 5}).json()
    rest = client.get(_SHOPS, params={"limit": 5, "offset": 5}).json()
    assert (first["has_more"], rest["has_more"]) == (True, False)
    pages = first["businesses"] + rest["businesses"]
    assert [s["business_stable_id"] for s in pages] == everything
    assert set(_ids(client, business_id=[_CAFE, _MARKET, "nonsense"])) == {_CAFE, _MARKET}
    assert _ids(client, business_id=["nonsense"]) == []
    assert client.get(_SHOPS, params={"limit": 51}).status_code == 422
