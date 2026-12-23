"""Platform categories and putting an offering into one."""

from __future__ import annotations

import uuid

import pytest
from fastapi.testclient import TestClient
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session

from app.db.models.consumer_catalog import CatalogCategory
from app.services.demo_catalog.seed import demo_business_stable_id
from tests.test_business_staff import (  # noqa: F401 (fixtures)
    _BREAD,
    _BUYER,
    _items_url,
    _sign_in,
    client,
    engine,
)
from tests.test_trade_rules import _bread, shop  # noqa: F401


@pytest.fixture
def bread_category(engine: Engine) -> str:  # noqa: F811
    def row(slug: str, order: int, parent: uuid.UUID | None = None) -> CatalogCategory:
        return CatalogCategory(
            id=uuid.uuid4(),
            parent_id=parent,
            slug=slug,
            name_uz=f"{slug} uz",
            name_ru=f"{slug} ru",
            name_en=f"{slug} en",
            sort_order=order,
        )

    with Session(engine) as session:
        shops, groceries = row("shops", 1), row("groceries", 0)
        session.add_all([shops, groceries])
        session.flush()
        dairy, bread = row("dairy", 1, groceries.id), row("bread", 0, groceries.id)
        session.add_all([dairy, bread])
        session.commit()
        return str(bread.id)


def test_everyone_sees_the_category_tree(client: TestClient, bread_category: str) -> None:
    response = client.get("/api/v1/catalog/categories")
    assert response.status_code == 200
    tree = response.json()["categories"]
    assert [(top["slug"], [c["slug"] for c in top["children"]]) for top in tree] == [
        ("groceries", ["bread", "dairy"]),
        ("shops", []),
    ]
    assert tree[0]["children"][0] == {
        "category_id": bread_category,
        "slug": "bread",
        "name_uz": "bread uz",
        "name_ru": "bread ru",
        "name_en": "bread en",
    }


def test_owner_sets_and_clears_the_category(client: TestClient, shop, bread_category: str) -> None:
    owner, buyer, _, _ = shop
    before = _bread(client, owner)
    assert before["category_id"] is None
    url = f"{_items_url()}/{before['catalog_item_id']}/category"
    saved = client.patch(url, headers=owner, json={"category_id": bread_category})
    assert (saved.status_code, saved.json()["category_id"]) == (200, bread_category)
    # The price did not change, so open quotes stay valid.
    assert saved.json()["pricing_revision"] == before["pricing_revision"]
    assert _bread(client, owner)["category_id"] == bread_category

    seen = client.get(
        f"/api/v1/catalog/businesses/{demo_business_stable_id('baraka-market')}/items",
        headers=buyer,
    ).json()["items"]
    assert {i["catalog_item_stable_id"]: i["category_id"] for i in seen}[_BREAD] == bread_category

    assert client.patch(url, headers=owner, json={}).status_code == 422
    missing = client.patch(url, headers=owner, json={"category_id": str(uuid.uuid4())})
    assert (missing.status_code, missing.json()["detail"]["code"]) == (404, "category_not_found")
    assert client.patch(url, headers=buyer, json={"category_id": None}).status_code == 404
    cleared = client.patch(url, headers=owner, json={"category_id": None})
    assert cleared.json()["category_id"] is None


def test_new_offering_can_start_in_a_category(client: TestClient, shop, bread_category: str) -> None:
    owner, *_ = shop
    body = {
        "catalog_item_stable_id": "patir",
        "offering_kind": "product",
        "title": "Patir",
        "unit_price_minor": 9000,
    }
    unknown = client.post(
        _items_url(), headers=owner, json={**body, "category_id": str(uuid.uuid4())}
    )
    assert unknown.status_code == 404
    created = client.post(_items_url(), headers=owner, json={**body, "category_id": bread_category})
    assert (created.status_code, created.json()["category_id"]) == (201, bread_category)
