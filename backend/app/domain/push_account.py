"""The Firebase service account that pushes are sent with."""

from __future__ import annotations

import json
from dataclasses import dataclass, field


@dataclass(frozen=True, slots=True)
class ServiceAccount:
    project_id: str
    client_email: str
    private_key: str = field(repr=False)


def parse_service_account(raw: str) -> ServiceAccount:
    """Read the JSON file Firebase gives. The error never quotes its content."""
    try:
        data = json.loads(raw)
        account = ServiceAccount(
            project_id=data["project_id"],
            client_email=data["client_email"],
            private_key=data["private_key"],
        )
        complete = all(
            isinstance(value, str) and value.strip()
            for value in (account.project_id, account.client_email, account.private_key)
        )
    except (ValueError, KeyError, TypeError):
        complete = False
    if not complete:
        raise ValueError(
            "QOSHNI_FIREBASE_SERVICE_ACCOUNT must be the whole JSON file with project_id, "
            "client_email and private_key."
        ) from None
    return account
