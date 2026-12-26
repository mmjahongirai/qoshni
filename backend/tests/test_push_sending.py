"""Pushes go out after the order change is committed, and never before."""

from __future__ import annotations

import base64
import json
from collections.abc import Generator

import httpx
import pytest
from fastapi.testclient import TestClient
from pydantic import ValidationError
from sqlalchemy import select
from sqlalchemy.engine import Engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import Settings, get_settings
from app.core.database import get_db
from app.db.models.identity import User
from app.db.models.notifications import UserNotification
from app.db.models.push_devices import PushDeviceToken
from app.domain.notifications import NotificationKind
from app.domain.profile import SupportedLocale
from app.domain.push_account import ServiceAccount
from app.main import create_app
from app.services.notifications.fcm import FcmSender, PushResult, rsa_signer
from app.services.notifications.push_dispatch import PushDispatcher
from app.services.notifications.push_texts import push_title
from tests.test_order_notifications import (  # noqa: F401 (fixture)
    _BUYER,
    _OWNER,
    _decision_url,
    _place_bread_order,
    _sign_in,
    engine,
)

_ACCOUNT = ServiceAccount(project_id="shop-1", client_email="a@b.test", private_key="none")


class _Sender:
    def __init__(self) -> None:
        self.sent: list[tuple[str, str, str, dict[str, str]]] = []
        self.answer = PushResult.SENT
        self.error: Exception | None = None

    def send(self, *, token: str, title: str, body: str, data: dict[str, str]) -> PushResult:
        if self.error:
            raise self.error
        self.sent.append((token, title, body, data))
        return self.answer

    def close(self) -> None:
        pass


@pytest.fixture
def sender() -> _Sender:
    return _Sender()


@pytest.fixture
def factory(engine: Engine) -> sessionmaker[Session]:  # noqa: F811
    return sessionmaker(bind=engine, autoflush=False, expire_on_commit=False)


@pytest.fixture
def pushes(
    factory: sessionmaker[Session], sender: _Sender
) -> Generator[PushDispatcher, None, None]:
    dispatcher = PushDispatcher(factory, sender)
    yield dispatcher
    dispatcher.close()


@pytest.fixture
def client(factory: sessionmaker[Session]) -> Generator[TestClient, None, None]:
    def override_db() -> Generator[Session, None, None]:
        with factory() as session:
            yield session

    application = create_app()
    application.dependency_overrides[get_db] = override_db
    yield TestClient(application)


def _settle(pushes: PushDispatcher) -> None:
    pushes._executor.submit(lambda: None).result(timeout=20)


def _add_device(client: TestClient, who: dict[str, str], token: str) -> None:
    answer = client.put(
        "/api/v1/me/push-devices", headers=who, json={"token": token, "platform": "android"}
    )
    assert answer.status_code == 204


def _notification(session: Session, key: str) -> UserNotification:
    user_id = session.scalar(select(User.id).limit(1))
    return UserNotification(
        recipient_user_id=user_id, kind=NotificationKind.SUPPORT_ANSWERED.value, dedupe_key=key
    )


def test_both_sides_of_an_order_get_one_push(
    client: TestClient, pushes: PushDispatcher, sender: _Sender
) -> None:
    buyer, owner = _sign_in(client, _BUYER), _sign_in(client, _OWNER)
    _add_device(client, buyer, "buyer-phone")
    _add_device(client, owner, "owner-phone")
    client.patch("/api/v1/me/preferences", headers=buyer, json={"preferred_language": "uz"})
    order_id = _place_bread_order(client, buyer)
    for _ in range(2):
        client.post(_decision_url(order_id, "acceptance"), headers=owner)
    _settle(pushes)

    assert [(token, title) for token, title, _, _ in sender.sent] == [
        ("owner-phone", "New order"),
        ("buyer-phone", "Buyurtmangiz qabul qilindi"),
    ]
    _, _, body, data = sender.sent[1]
    assert "Baraka Market" in body
    assert data["order_id"] == order_id
    assert data["kind"] == "order_accepted"


def test_a_token_that_is_gone_is_forgotten(
    client: TestClient, pushes: PushDispatcher, sender: _Sender, factory: sessionmaker[Session]
) -> None:
    buyer, owner = _sign_in(client, _BUYER), _sign_in(client, _OWNER)
    _add_device(client, owner, "old-phone")
    sender.answer = PushResult.TOKEN_GONE
    _place_bread_order(client, buyer)
    _settle(pushes)
    with factory() as session:
        assert session.scalars(select(PushDeviceToken)).all() == []


def test_a_broken_sender_does_not_stop_the_order(
    client: TestClient, pushes: PushDispatcher, sender: _Sender
) -> None:
    buyer, owner = _sign_in(client, _BUYER), _sign_in(client, _OWNER)
    _add_device(client, owner, "owner-phone")
    sender.error = RuntimeError("down")
    _place_bread_order(client, buyer)
    _settle(pushes)
    sender.error = None
    _place_bread_order(client, buyer)
    _settle(pushes)
    assert len(sender.sent) == 1


def test_nothing_is_sent_for_a_rollback(
    client: TestClient, pushes: PushDispatcher, sender: _Sender, factory: sessionmaker[Session]
) -> None:
    owner = _sign_in(client, _OWNER)
    _add_device(client, owner, "owner-phone")
    with factory() as session:
        session.add(_notification(session, "undone"))
        session.flush()
        session.rollback()

        with session.begin_nested():
            session.add(_notification(session, "undone too"))
        _settle(pushes)
        assert sender.sent == []
        session.rollback()

        savepoint = session.begin_nested()
        session.add(_notification(session, "undone savepoint"))
        session.flush()
        savepoint.rollback()
        session.commit()
    _settle(pushes)
    assert sender.sent == []


def test_every_kind_has_a_text_in_every_language() -> None:
    for language in SupportedLocale:
        assert len({push_title(kind, language) for kind in NotificationKind}) == len(
            NotificationKind
        )
    assert push_title("order_placed", None) == push_title("order_placed", "uz")


def _firebase(requests: list[httpx.Request], *answers: httpx.Response) -> httpx.MockTransport:
    waiting = list(answers)

    def handle(request: httpx.Request) -> httpx.Response:
        requests.append(request)
        if request.url.host == "oauth2.googleapis.com":
            return httpx.Response(200, json={"access_token": "t", "expires_in": 3600})
        return waiting.pop(0)

    return httpx.MockTransport(handle)


def _send(sender: FcmSender) -> PushResult:
    return sender.send(token="device", title="T", body="B", data={"kind": "k"})


def test_firebase_request_and_answers() -> None:
    now = [1000.0]
    gone = {"error": {"status": "NOT_FOUND", "details": [{"errorCode": "UNREGISTERED"}]}}
    requests: list[httpx.Request] = []
    sender = FcmSender(
        _ACCOUNT,
        sign=lambda data: b"signature",
        clock=lambda: now[0],
        transport=_firebase(
            requests,
            httpx.Response(200, json={"name": "x"}),
            httpx.Response(404, json=gone),
            httpx.Response(404, json={"error": {"status": "NOT_FOUND"}}),
            httpx.Response(401),
            httpx.Response(200, json={}),
            httpx.Response(200, json={}),
        ),
    )
    assert [_send(sender) for _ in range(5)] == [
        PushResult.SENT,
        PushResult.TOKEN_GONE,
        PushResult.FAILED,
        PushResult.FAILED,
        PushResult.SENT,
    ]
    now[0] += 3600
    assert _send(sender) is PushResult.SENT

    # Signed in at first, again after the 401, and again once the hour was over.
    assert [r.url.host for r in requests].count("oauth2.googleapis.com") == 3
    statement = requests[0].content.decode().split("assertion=")[1].split(".")[1]
    claims = json.loads(base64.urlsafe_b64decode(statement + "=="))
    assert claims["iss"] == "a@b.test"
    assert claims["exp"] - claims["iat"] == 3600
    push = requests[1]
    assert push.url.path == "/v1/projects/shop-1/messages:send"
    assert push.headers["Authorization"] == "Bearer t"
    message = json.loads(push.content)["message"]
    assert message["token"] == "device"
    assert message["notification"] == {"title": "T", "body": "B"}


def test_no_connection_is_a_failure() -> None:
    def refuse(request: httpx.Request) -> httpx.Response:
        raise httpx.ConnectError("down", request=request)

    sender = FcmSender(_ACCOUNT, sign=lambda data: b"", transport=httpx.MockTransport(refuse))
    assert _send(sender) is PushResult.FAILED


def test_the_statement_is_signed_with_the_key() -> None:
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import padding, rsa

    key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    pem = key.private_bytes(
        serialization.Encoding.PEM,
        serialization.PrivateFormat.PKCS8,
        serialization.NoEncryption(),
    ).decode()
    signature = rsa_signer(pem)(b"text")
    key.public_key().verify(signature, b"text", padding.PKCS1v15(), hashes.SHA256())


def test_the_setting_is_checked_without_showing_it() -> None:
    assert Settings().push_account is None
    assert Settings(firebase_service_account=" ").push_account is None
    good = json.dumps({"project_id": "p", "client_email": "e", "private_key": "TOPSECRET"})
    account = Settings(firebase_service_account=good).push_account
    assert account is not None and account.project_id == "p"
    assert "TOPSECRET" not in repr(account)
    for bad in ('{"private_key": "TOPSECRET"', '{"private_key": "TOPSECRET"}'):
        with pytest.raises(ValidationError) as caught:
            Settings(firebase_service_account=bad)
        assert "TOPSECRET" not in str(caught.value)


def test_the_server_sends_only_with_the_setting(
    engine: Engine,  # noqa: F811
    sender: _Sender,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    accounts: list[ServiceAccount] = []

    def make(account: ServiceAccount) -> _Sender:
        accounts.append(account)
        return sender

    monkeypatch.setattr("app.main.FcmSender", make)
    # The application's own engine has pool settings that SQLite does not take.
    own = sessionmaker(bind=engine, expire_on_commit=False)
    monkeypatch.setattr("app.main.get_session_factory", lambda: own)

    def one_message(key: str) -> None:
        with TestClient(create_app()), own() as session:
            session.add(_notification(session, key))
            session.commit()

    with own() as session:
        user_id = session.scalar(select(User.id).limit(1))
        session.add(PushDeviceToken(user_id=user_id, token="phone", platform="android"))
        session.commit()
    one_message("off")
    assert accounts == []

    monkeypatch.setenv(
        "QOSHNI_FIREBASE_SERVICE_ACCOUNT",
        json.dumps({"project_id": "p", "client_email": "e", "private_key": "k"}),
    )
    get_settings.cache_clear()
    one_message("on")
    assert [account.project_id for account in accounts] == ["p"]
    assert [title for _, title, _, _ in sender.sent] == ["Support answered you"]
