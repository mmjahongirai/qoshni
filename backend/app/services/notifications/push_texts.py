"""Push texts. They match the in-app titles (``accountNotification…`` in the app)."""

from __future__ import annotations

from app.domain.notifications import NotificationKind
from app.domain.profile import SupportedLocale

_K = NotificationKind
_TITLES: dict[SupportedLocale, dict[NotificationKind, str]] = {
    SupportedLocale.UZBEK: {
        _K.ORDER_PLACED: "Yangi buyurtma",
        _K.ORDER_CANCELLED: "Xaridor buyurtmani bekor qildi",
        _K.REVIEW_RECEIVED: "Do‘koningizga yangi sharh",
        _K.ORDER_ACCEPTED: "Buyurtmangiz qabul qilindi",
        _K.ORDER_REJECTED: "Buyurtmangiz rad etildi",
        _K.ORDER_EXPIRED: "Buyurtma muddati o‘tdi — do‘kon vaqtida javob bermadi",
        _K.ORDER_READY: "Buyurtmangiz tayyor — olib ketishingiz mumkin",
        _K.ORDER_OUT_FOR_DELIVERY: "Buyurtmangiz yo‘lga chiqdi",
        _K.ORDER_FULFILLED: "Buyurtma topshirildi. Rahmat!",
        _K.REVIEW_REPLIED: "Do‘kon sharhingizga javob berdi",
        _K.SUPPORT_ANSWERED: "Yordam xizmati javob berdi",
    },
    SupportedLocale.RUSSIAN: {
        _K.ORDER_PLACED: "Новый заказ",
        _K.ORDER_CANCELLED: "Покупатель отменил заказ",
        _K.REVIEW_RECEIVED: "Новый отзыв о вашем магазине",
        _K.ORDER_ACCEPTED: "Ваш заказ принят",
        _K.ORDER_REJECTED: "Ваш заказ отклонён",
        _K.ORDER_EXPIRED: "Срок заказа истёк — магазин не ответил вовремя",
        _K.ORDER_READY: "Ваш заказ готов — можно забрать",
        _K.ORDER_OUT_FOR_DELIVERY: "Ваш заказ в пути",
        _K.ORDER_FULFILLED: "Заказ выдан. Спасибо!",
        _K.REVIEW_REPLIED: "Магазин ответил на ваш отзыв",
        _K.SUPPORT_ANSWERED: "Поддержка вам ответила",
    },
    SupportedLocale.ENGLISH: {
        _K.ORDER_PLACED: "New order",
        _K.ORDER_CANCELLED: "The buyer cancelled the order",
        _K.REVIEW_RECEIVED: "New review of your store",
        _K.ORDER_ACCEPTED: "Your order was accepted",
        _K.ORDER_REJECTED: "Your order was declined",
        _K.ORDER_EXPIRED: "Your order expired — the store did not answer in time",
        _K.ORDER_READY: "Your order is ready — you can pick it up",
        _K.ORDER_OUT_FOR_DELIVERY: "Your order is on its way",
        _K.ORDER_FULFILLED: "Your order was handed over. Thank you!",
        _K.REVIEW_REPLIED: "The store answered your review",
        _K.SUPPORT_ANSWERED: "Support answered you",
    },
}


def push_title(kind: str, language: str | None) -> str:
    """Uzbek for someone who has not chosen a language."""
    locale = SupportedLocale(language) if language else SupportedLocale.UZBEK
    return _TITLES[locale][NotificationKind(kind)]
