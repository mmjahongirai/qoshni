"""Authentication-related FastAPI dependencies."""

from __future__ import annotations

from threading import Lock

from fastapi import Depends

from app.core.config import Settings, get_settings
from app.services.auth.eskiz_provider import EskizOtpDeliveryProvider
from app.services.auth.otp_provider import OtpDeliveryProvider, UnconfiguredOtpDeliveryProvider

_unconfigured = UnconfiguredOtpDeliveryProvider()
_providers: dict[tuple[str, ...], OtpDeliveryProvider] = {}
_providers_lock = Lock()


def otp_delivery_provider_for(settings: Settings) -> OtpDeliveryProvider:
    """One provider per gateway configuration, so the Eskiz token is reused."""

    if settings.otp_sms_provider != "eskiz":
        return _unconfigured
    assert settings.eskiz_email is not None and settings.eskiz_password is not None
    password = settings.eskiz_password.get_secret_value()
    key = (
        settings.eskiz_base_url,
        settings.eskiz_email,
        password,
        settings.eskiz_sender,
        settings.otp_sms_template,
        str(settings.eskiz_timeout_seconds),
    )
    with _providers_lock:
        provider = _providers.get(key)
        if provider is None:
            provider = EskizOtpDeliveryProvider(
                base_url=settings.eskiz_base_url,
                email=settings.eskiz_email,
                password=password,
                sender=settings.eskiz_sender,
                template=settings.otp_sms_template,
                timeout_seconds=settings.eskiz_timeout_seconds,
            )
            _providers[key] = provider
        return provider


def get_otp_delivery_provider(
    settings: Settings = Depends(get_settings),
) -> OtpDeliveryProvider:
    """Return the runtime OTP delivery provider (SMS gateway when configured)."""

    return otp_delivery_provider_for(settings)
