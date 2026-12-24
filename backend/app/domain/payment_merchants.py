"""The shops' own Payme and Click accounts, read from server settings only.

Keys never reach the database or a client. Each account belongs to one shop,
so the money goes to that shop and the platform never holds it.
"""

from __future__ import annotations

import json
import uuid
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, SecretStr, TypeAdapter, model_validator

from app.domain.online_payment import OnlinePaymentProvider


class PaymentMerchant(BaseModel):
    model_config = ConfigDict(extra="forbid", frozen=True, hide_input_in_errors=True)

    provider: Literal["payme", "click"]
    business_id: uuid.UUID
    merchant_id: str = Field(pattern=r"^[A-Za-z0-9_-]{1,64}$")
    # Click only.
    service_id: str | None = Field(default=None, pattern=r"^[0-9]{1,18}$")
    secret_key: SecretStr = Field(min_length=8)

    @model_validator(mode="after")
    def _service_is_for_click(self) -> "PaymentMerchant":
        if (self.provider == "click") != (self.service_id is not None):
            raise ValueError("service_id is required for click and not used by payme.")
        return self

    @property
    def ref(self) -> str:
        """What tells this account apart in the provider's requests."""
        return self.service_id or self.merchant_id


_LIST = TypeAdapter(tuple[PaymentMerchant, ...])


def parse_merchants(raw: str) -> tuple[PaymentMerchant, ...]:
    """Raises ``ValueError`` without repeating any of the input."""
    if not raw.strip():
        return ()
    try:
        merchants = _LIST.validate_python(json.loads(raw))
    except ValueError:
        raise ValueError(
            "QOSHNI_ONLINE_PAYMENT_MERCHANTS must be a JSON list of valid merchant accounts."
        ) from None
    for unique in (
        {(m.provider, m.business_id) for m in merchants},
        {(m.provider, m.ref) for m in merchants},
        {(m.provider, m.secret_key.get_secret_value()) for m in merchants},
    ):
        if len(unique) != len(merchants):
            raise ValueError(
                "QOSHNI_ONLINE_PAYMENT_MERCHANTS repeats a shop, an account or a key."
            )
    return merchants


def merchant_for(
    merchants: tuple[PaymentMerchant, ...],
    provider: OnlinePaymentProvider,
    business_id: uuid.UUID,
) -> PaymentMerchant | None:
    for merchant in merchants:
        if merchant.provider == provider and merchant.business_id == business_id:
            return merchant
    return None
