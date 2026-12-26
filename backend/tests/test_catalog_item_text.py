"""Renaming an offering and describing it."""

from __future__ import annotations

import uuid

import pytest
from alembic import command
from alembic.config import Config
from fastapi.testclient import TestClient
from sqlalchemy import inspect
from sqlalchemy.engine import Engine

from tests.test_business_staff import _items_url, client, engine  # noqa: F401 (fixtures)
from tests.test_business_staff_migration import (  # noqa: F401 (fixtures)
    alembic_config,
    engine as migrated_engine,
    sqlite_url,
)
from tests.test_trade_rules import _bread, shop  # noqa: F401


def _url(item: dict) -> str:
    return f"{_items_url()}/{item['catalog_item_id']}/text"


def _for_sale(client: TestClient, item: dict) -> dict:  # noqa: F811
    stable_id = f"business:onboarding:{item['business_application_id']}"
    items = client.get(f"/api/v1/catalog/businesses/{stable_id}/items").json()["items"]
    return next(x for x in items if x["catalog_item_stable_id"] == item["catalog_item_stable_id"])


def test_buyers_see_the_new_name_and_description(client: TestClient, shop) -> None:  # noqa: F811
    owner = shop[0]
    before = _bread(client, owner)
    assert before["description"] == ""
    saved = client.patch(
        _url(before),
        headers=owner,
        json={"title": "  Issiq non ", "description": " Tandirda yopilgan.\nHar kuni yangi. "},
    )
    assert saved.status_code == 200
    seen = _for_sale(client, before)
    for item in (saved.json(), seen):
        assert item["title"] == "Issiq non"
        assert item["description"] == "Tandirda yopilgan.\nHar kuni yangi."
        # The price did not change, so open quotes stay valid.
        assert item["pricing_revision"] == before["pricing_revision"]

    client.patch(_url(before), headers=owner, json={"title": "Non", "description": ""})
    assert _for_sale(client, before)["description"] == ""


@pytest.mark.parametrize(
    "body",
    [
        {"title": "   ", "description": ""},
        {"title": "x" * 257, "description": ""},
        {"title": "Non", "description": "x" * 2001},
        {"title": "Non"},
    ],
)
def test_bad_text_is_refused(client: TestClient, shop, body: dict) -> None:  # noqa: F811
    owner = shop[0]
    before = _bread(client, owner)
    assert client.patch(_url(before), headers=owner, json=body).status_code == 422
    assert _bread(client, owner)["title"] == before["title"]


def test_only_the_shop_changes_its_text(client: TestClient, shop) -> None:  # noqa: F811
    owner, buyer, _, _ = shop
    item = _bread(client, owner)
    body = {"title": "Boshqa", "description": ""}
    assert client.patch(_url(item), json=body).status_code == 401
    assert client.patch(_url(item), headers=buyer, json=body).status_code == 404
    missing = {"catalog_item_id": uuid.uuid4()}
    assert client.patch(_url(missing), headers=owner, json=body).status_code == 404
    assert _bread(client, owner)["title"] == item["title"]


def test_the_column_comes_and_goes(alembic_config: Config, migrated_engine: Engine) -> None:  # noqa: F811
    def columns() -> set[str]:
        return {c["name"] for c in inspect(migrated_engine).get_columns("consumer_catalog_items")}

    command.upgrade(alembic_config, "head")
    assert "description" in columns()
    command.downgrade(alembic_config, "b0a1f0320001")
    assert "description" not in columns()
