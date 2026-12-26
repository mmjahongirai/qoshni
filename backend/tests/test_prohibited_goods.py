"""Goods nobody may sell do not get into a catalog."""

from __future__ import annotations

import pytest
from fastapi.testclient import TestClient

from app.domain.prohibited_goods import names_prohibited_goods
from tests.test_business_staff import _items_url, client, engine  # noqa: F401 (fixtures)
from tests.test_trade_rules import _bread, shop  # noqa: F401


@pytest.mark.parametrize(
    "title",
    [
        "Aroq 0.5 l",
        "O‘zbekiston arog‘i",
        "SIGARETLAR blok",
        "Коньяк 5 звёзд",
        "Пиво светлое",
        "Насвай",
        "To'pponcha",
        "Ружьё охотничье",
        "Vape, 2000 puff",
        "Ароқ",
    ],
)
def test_prohibited_names(title: str) -> None:
    assert names_prohibited_goods(title)


@pytest.mark.parametrize(
    "title",
    [
        "Issiq non",
        "Alkogolsiz pivo",
        "Безалкогольное пиво",
        "Vino uchun qadah",
        "Бокал для вина",
        "Сумка цвета коньяк",
        "O‘yinchoq miltiq",
        "Виноград",
        "Vinograd",
        "Винный уксус",
        "Арок из шаров",
        "Клеевой пистолет",
        "Таблетки для посудомойки",
        "Героиня: роман",
        "Dori qutisi",
    ],
)
def test_ordinary_names(title: str) -> None:
    assert not names_prohibited_goods(title)


def test_the_catalog_refuses_them(client: TestClient, shop) -> None:  # noqa: F811
    owner = shop[0]
    bread = _bread(client, owner)
    created = client.post(
        _items_url(),
        headers=owner,
        json={
            "catalog_item_stable_id": "item-x",
            "offering_kind": "product",
            "title": "Aroq 0.5 l",
            "unit_price_minor": 50000,
        },
    )
    renamed = client.patch(
        f"{_items_url()}/{bread['catalog_item_id']}/text",
        headers=owner,
        json={"title": "Sigaret", "description": ""},
    )
    for answer in (created, renamed):
        assert answer.status_code == 422
        assert answer.json()["detail"]["code"] == "prohibited_goods"
    assert _bread(client, owner)["title"] == bread["title"]
