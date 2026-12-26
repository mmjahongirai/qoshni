"""The caller's network address, for limits only: never for access decisions."""

from __future__ import annotations

from starlette.types import Scope


def client_ip(scope: Scope, header: str) -> str:
    """Prefer the header the hosting edge sets itself.

    X-Forwarded-For is not usable here: the host appends to whatever the caller sent,
    so the first address can be made up.
    """
    if header:
        wanted = header.lower().encode("latin-1")
        for name, value in scope.get("headers", []):
            if name == wanted and value.strip():
                return value.decode("latin-1").strip()[:64]
    client = scope.get("client")
    return client[0] if client else "unknown"
