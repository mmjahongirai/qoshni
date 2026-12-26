"""Environment-based application configuration."""

import re
from functools import lru_cache
from pathlib import Path
from typing import Literal

from pydantic import AliasChoices, Field, SecretStr, field_validator, model_validator
from pydantic_settings import BaseSettings, SettingsConfigDict
from pydantic_core import PydanticCustomError
from sqlalchemy.engine import make_url

from app.domain.legal import LEGAL_VERSION_PATTERN
from app.domain.payment_merchants import PaymentMerchant, parse_merchants
from app.domain.push_account import ServiceAccount, parse_service_account


_ENV_FILE = Path(__file__).resolve().parents[2] / ".env"
_CORS_ORIGIN_PATTERN = re.compile(r"https?://[A-Za-z0-9.-]+(:[0-9]{1,5})?")
_E164_PATTERN = re.compile(r"\+[1-9]\d{7,14}")
_MAX_TEST_OTP_PHONES = 10


def redact_database_url(url: str) -> str:
    """Return a database URL with credentials masked for logs and errors."""

    try:
        parsed = make_url(url)
        if parsed.password is not None:
            return str(parsed.set(password="***"))
        return str(parsed)
    except Exception:
        if "@" in url and "://" in url:
            scheme, remainder = url.split("://", maxsplit=1)
            if "@" in remainder and ":" in remainder.split("@", maxsplit=1)[0]:
                userinfo, hostpart = remainder.rsplit("@", maxsplit=1)
                user = userinfo.split(":", maxsplit=1)[0]
                return f"{scheme}://{user}:***@{hostpart}"
        return "<redacted-database-url>"


class Settings(BaseSettings):
    """Runtime settings with safe, non-secret defaults."""

    app_name: str = "QO'SHNI Backend"
    service_name: str = "qoshni-backend"
    app_version: str = "0.1.0"
    api_v1_prefix: str = "/api/v1"
    environment: Literal["development", "staging", "production"] = "development"
    database_url: SecretStr | None = Field(
        default=None,
        validation_alias=AliasChoices("QOSHNI_DATABASE_URL", "DATABASE_URL"),
    )
    database_pool_size: int = Field(default=5, ge=1)
    database_max_overflow: int = Field(default=10, ge=0)
    database_pool_timeout: int = Field(default=30, ge=1)
    database_pool_recycle: int = Field(default=1800, ge=0)
    database_echo: bool = Field(
        default=False,
        description="SQLAlchemy SQL echo for local debugging only; keep disabled in production.",
    )
    auth_otp_ttl_seconds: int = Field(default=300, ge=60, le=900)
    auth_otp_max_attempts: int = Field(default=5, ge=1, le=10)
    auth_otp_code_length: int = Field(default=6, ge=4, le=8)
    auth_access_token_ttl_seconds: int = Field(default=900, ge=60, le=3600)
    auth_refresh_token_ttl_seconds: int = Field(
        default=30 * 24 * 3600,
        ge=3600,
        le=90 * 24 * 3600,
    )
    auth_otp_request_max_per_window: int = Field(default=5, ge=1, le=20)
    auth_otp_request_window_seconds: int = Field(default=900, ge=60, le=86400)
    auth_otp_sms_max_per_hour: int = Field(
        default=300,
        ge=1,
        description="Sign-in SMS for all numbers together, so an attack cannot spend the balance.",
    )
    client_ip_header: str = Field(
        default="",
        pattern=r"^[A-Za-z0-9-]*$",
        description=(
            "Header the hosting edge sets to the caller's address, e.g. cf-connecting-ip. "
            "Only name one the edge overwrites. Empty uses the connection's address."
        ),
    )
    rate_limit_otp_requests_per_ip: int = Field(default=30, ge=1, description="Per 15 minutes.")
    rate_limit_otp_verifies_per_ip: int = Field(default=100, ge=1, description="Per 15 minutes.")
    rate_limit_writes_per_ip: int = Field(default=600, ge=1, description="Per minute.")
    rate_limit_writes_per_token: int = Field(default=60, ge=1, description="Per minute.")
    slow_request_ms: int = Field(default=1500, ge=1, description="Log requests at least this slow.")
    release: str = Field(
        default="",
        validation_alias=AliasChoices("QOSHNI_RELEASE", "RENDER_GIT_COMMIT"),
        description="Commit this process runs; Render sets it.",
    )
    sentry_dsn: SecretStr | None = Field(
        default=None, description="Sentry project address for crash reports. Empty sends none."
    )
    firebase_service_account: SecretStr | None = Field(
        default=None,
        description="The service account JSON from Firebase. Empty sends no push notifications.",
    )
    auth_secret_digest_key: SecretStr | None = Field(
        default=None,
        description=(
            "Server-only HMAC key for OTP and refresh-token digests. Required "
            "before authentication endpoints are enabled; never ship to clients."
        ),
    )
    auth_test_otp_phones: str = Field(
        default="",
        description=(
            "Comma-separated E.164 test numbers that sign in with QOSHNI_AUTH_TEST_OTP_CODE "
            "instead of SMS (pre-launch testing, store review accounts). Empty disables it."
        ),
    )
    otp_sms_provider: Literal["none", "eskiz"] = Field(
        default="none",
        description="SMS gateway for sign-in codes. 'none' sends nothing (only test numbers work).",
    )
    eskiz_base_url: str = Field(default="https://notify.eskiz.uz/api")
    eskiz_email: str | None = Field(default=None, description="Eskiz account login.")
    eskiz_password: SecretStr | None = Field(default=None, description="Eskiz account password.")
    eskiz_sender: str = Field(
        default="4546",
        description="Eskiz 'from' value: the approved alpha sender name, or 4546 by default.",
    )
    eskiz_timeout_seconds: float = Field(default=15.0, ge=1.0, le=60.0)
    otp_sms_template: str = Field(
        default="QO'SHNI: kirish kodingiz {code}. Kodni hech kimga aytmang.",
        max_length=320,
        description=(
            "Sign-in SMS text; must contain {code}. Eskiz sends only texts it has approved, "
            "so this must match the template approved in the Eskiz cabinet exactly."
        ),
    )
    auth_test_otp_code: SecretStr | None = Field(
        default=None,
        description="Fixed OTP for the test numbers only. Never logged or returned.",
    )
    object_storage_provider: Literal["local", "s3"] | None = None
    object_storage_bucket: str | None = None
    object_storage_region: str | None = None
    object_storage_endpoint: str | None = None
    object_storage_access_key_id: SecretStr | None = None
    object_storage_secret_access_key: SecretStr | None = None
    onboarding_document_max_bytes: int = Field(default=10 * 1024 * 1024, ge=1)
    onboarding_document_upload_url_ttl_seconds: int = Field(default=900, ge=60)
    object_storage_local_root: Path | None = None
    malware_scanner_provider: Literal["clamav", "fake"] | None = None
    malware_scanner_host: str = Field(default="127.0.0.1")
    malware_scanner_port: int = Field(default=3310, ge=1, le=65535)
    malware_scanner_timeout_seconds: float = Field(default=30.0, ge=1.0, le=300.0)
    consumer_catalog_enabled: bool = Field(
        default=False,
        description=(
            "Serve checkout pricing from the SQL consumer catalog. When false, checkout "
            "and order endpoints fail closed with 503 authoritative_catalog_unavailable."
        ),
    )
    reservation_maintenance_enabled: bool = Field(
        default=False,
        description=(
            "Allow the separate reservation-maintenance process to expire stale holds. "
            "The API process never starts that loop. Default false."
        ),
    )
    reservation_maintenance_interval_seconds: int = Field(default=60, ge=5, le=3600)
    reservation_maintenance_worker_id: str = Field(
        default="reservation-maintenance",
        min_length=1,
        max_length=64,
    )
    online_payments_enabled: bool = Field(
        default=False,
        description=(
            "Offer Payme and Click for accepted orders. When false no new online payment "
            "starts, but one already begun can still finish or be cancelled."
        ),
    )
    online_payment_merchants: SecretStr = Field(
        default=SecretStr(""),
        description=(
            "JSON list of the shops' own accounts: provider, business_id, merchant_id, "
            "secret_key and, for Click, service_id. Never logged or returned."
        ),
    )
    online_payment_return_url: str = Field(
        default="",
        # The other characters would break Payme's link: ";" separates its fields,
        # and "?", ">" and "~" can become "/" or "+" in base64.
        pattern=r"^(https://[^;?>~\s]+)?$",
        description="Page the buyer returns to after paying.",
    )
    payme_checkout_url: str = Field(
        default="https://checkout.paycom.uz", pattern=r"^https://[^\s?]+[^\s?/]$"
    )
    click_checkout_url: str = Field(
        default="https://my.click.uz/services/pay/", pattern=r"^https://[^\s?]+$"
    )
    legal_version: str = Field(
        default="",
        pattern=rf"^({LEGAL_VERSION_PATTERN})?$",
        description=(
            "Date of the approved terms and privacy policy, the same as in the app. "
            "Signed-in people must agree to it. Empty asks nobody."
        ),
    )
    cors_allowed_origins: str = Field(
        default="",
        description=(
            "Comma-separated browser origins allowed to call the API, e.g. "
            "'https://app.example.com,https://admin.example.com'. Empty disables CORS."
        ),
    )
    cors_allowed_origin_regex: str | None = Field(
        default=None,
        description=(
            "Optional anchored regex for extra allowed origins, such as preview "
            "deployments. Must start with '^https://' and end with '$'."
        ),
    )

    model_config = SettingsConfigDict(
        env_file=_ENV_FILE,
        env_prefix="QOSHNI_",
        extra="ignore",
        populate_by_name=True,
        hide_input_in_errors=True,
    )

    @property
    def staff_second_factor_required(self) -> bool:
        """Staff screens need a code from an authenticator app, except in local work."""
        return self.environment != "development"

    @field_validator("database_url", mode="before")
    @classmethod
    def validate_database_url(cls, value: object) -> SecretStr | None:
        if value is None or value == "":
            return None
        if isinstance(value, SecretStr):
            raw = value.get_secret_value()
        else:
            raw = str(value)

        try:
            make_url(raw)
        except Exception:
            raise PydanticCustomError(
                "database_url_invalid",
                "Invalid database URL format: {safe_url}",
                {"safe_url": redact_database_url(raw)},
            )

        return SecretStr(raw)

    @field_validator("cors_allowed_origins", mode="before")
    @classmethod
    def validate_cors_allowed_origins(cls, value: object) -> str:
        if value is None:
            return ""
        origins = [item.strip() for item in str(value).split(",") if item.strip()]
        for origin in origins:
            if not _CORS_ORIGIN_PATTERN.fullmatch(origin):
                raise PydanticCustomError(
                    "cors_origin_invalid",
                    "Invalid CORS origin {origin!r}: use scheme://host[:port] with no "
                    "path, trailing slash or wildcard.",
                    {"origin": origin},
                )
        return ",".join(origins)

    @field_validator("cors_allowed_origin_regex", mode="before")
    @classmethod
    def validate_cors_allowed_origin_regex(cls, value: object) -> str | None:
        if value is None or str(value).strip() == "":
            return None
        pattern = str(value).strip()
        if not pattern.startswith("^https://") or not pattern.endswith("$"):
            raise PydanticCustomError(
                "cors_origin_regex_invalid",
                "CORS origin regex must start with '^https://' and end with '$'.",
            )
        try:
            re.compile(pattern)
        except re.error:
            raise PydanticCustomError(
                "cors_origin_regex_invalid",
                "CORS origin regex does not compile.",
            )
        return pattern

    @field_validator("auth_test_otp_phones", mode="before")
    @classmethod
    def validate_auth_test_otp_phones(cls, value: object) -> str:
        if value is None:
            return ""
        phones = [item.strip() for item in str(value).split(",") if item.strip()]
        if len(phones) > _MAX_TEST_OTP_PHONES:
            raise PydanticCustomError(
                "auth_test_otp_phones_invalid",
                "At most {limit} test OTP phone numbers are allowed.",
                {"limit": _MAX_TEST_OTP_PHONES},
            )
        for phone in phones:
            if not _E164_PATTERN.fullmatch(phone):
                raise PydanticCustomError(
                    "auth_test_otp_phones_invalid",
                    "Test OTP phone numbers must be E.164, e.g. +998900000001.",
                )
        return ",".join(dict.fromkeys(phones))

    @property
    def test_otp_phones(self) -> frozenset[str]:
        return frozenset(item for item in self.auth_test_otp_phones.split(",") if item)

    @model_validator(mode="after")
    def validate_auth_test_otp_policy(self) -> "Settings":
        if not self.test_otp_phones:
            return self
        code = self.auth_test_otp_code.get_secret_value() if self.auth_test_otp_code else ""
        if not code.isdigit() or len(code) != self.auth_otp_code_length:
            raise ValueError(
                "QOSHNI_AUTH_TEST_OTP_PHONES requires QOSHNI_AUTH_TEST_OTP_CODE with exactly "
                "QOSHNI_AUTH_OTP_CODE_LENGTH digits.",
            )
        return self

    @model_validator(mode="after")
    def validate_otp_sms_policy(self) -> "Settings":
        if self.otp_sms_provider != "eskiz":
            return self
        if not self.eskiz_email or not self.eskiz_email.strip() or self.eskiz_password is None:
            raise ValueError(
                "QOSHNI_OTP_SMS_PROVIDER=eskiz requires QOSHNI_ESKIZ_EMAIL and QOSHNI_ESKIZ_PASSWORD.",
            )
        if self.otp_sms_template.count("{code}") != 1:
            raise ValueError("QOSHNI_OTP_SMS_TEMPLATE must contain {code} exactly once.")
        if not self.eskiz_base_url.startswith("https://"):
            raise ValueError("QOSHNI_ESKIZ_BASE_URL must use https://.")
        return self

    @property
    def push_account(self) -> ServiceAccount | None:
        raw = self.firebase_service_account
        if raw is None or not raw.get_secret_value().strip():
            return None
        return parse_service_account(raw.get_secret_value())

    @model_validator(mode="after")
    def validate_push_account(self) -> "Settings":
        _ = self.push_account
        return self

    @property
    def payment_merchants(self) -> tuple[PaymentMerchant, ...]:
        return parse_merchants(self.online_payment_merchants.get_secret_value())

    @model_validator(mode="after")
    def validate_online_payment_policy(self) -> "Settings":
        merchants = self.payment_merchants  # Checked even while switched off.
        if self.online_payments_enabled and not merchants:
            raise ValueError(
                "QOSHNI_ONLINE_PAYMENTS_ENABLED requires QOSHNI_ONLINE_PAYMENT_MERCHANTS.",
            )
        return self

    @property
    def cors_origins(self) -> list[str]:
        return [item for item in self.cors_allowed_origins.split(",") if item]

    @model_validator(mode="after")
    def validate_cors_policy(self) -> "Settings":
        if self.environment == "production":
            insecure = [o for o in self.cors_origins if not o.startswith("https://")]
            if insecure:
                raise ValueError("Production CORS origins must use https://.")
        return self

    @model_validator(mode="after")
    def validate_object_storage_policy(self) -> "Settings":
        if self.object_storage_provider == "local" and self.environment == "production":
            raise ValueError(
                "Local object storage cannot be enabled when QOSHNI_ENVIRONMENT is production.",
            )
        if self.object_storage_provider == "s3":
            if not self.object_storage_bucket or not str(self.object_storage_bucket).strip():
                raise ValueError("S3 object storage requires QOSHNI_OBJECT_STORAGE_BUCKET.")
            if self.object_storage_access_key_id is None or self.object_storage_secret_access_key is None:
                raise ValueError("S3 object storage requires credential settings.")
            if not self.object_storage_region or not str(self.object_storage_region).strip():
                raise ValueError("S3 object storage requires QOSHNI_OBJECT_STORAGE_REGION.")
        if self.malware_scanner_provider == "fake" and self.environment == "production":
            raise ValueError("Fake malware scanner cannot be enabled in production.")
        if self.environment == "production" and self.malware_scanner_provider != "clamav":
            raise ValueError(
                "Production requires QOSHNI_MALWARE_SCANNER_PROVIDER=clamav when uploads are enabled.",
            )
        return self

    @property
    def database_configured(self) -> bool:
        return self.database_url is not None


@lru_cache
def get_settings() -> Settings:
    """Return the cached application settings."""

    return Settings()
