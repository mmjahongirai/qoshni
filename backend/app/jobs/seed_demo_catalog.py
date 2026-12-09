"""Load the pre-launch demo catalog (sample businesses, offerings, stock).

Usage (from ``backend/``)::

    python -m app.jobs.seed_demo_catalog --yes-demo-data

Safe to run more than once: rows are matched by deterministic IDs and
updated in place; existing stock balances are left untouched.
"""

from __future__ import annotations

import argparse
import json
import re
import sys

from sqlalchemy.orm import Session

from app.core.database import get_engine
from app.services.demo_catalog.seed import (
    DEFAULT_DEMO_OWNER_PHONE,
    DEFAULT_OPENING_STOCK,
    seed_demo_catalog,
)

_E164 = re.compile(r"\+[1-9]\d{7,14}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Create or refresh the demo catalog.")
    parser.add_argument(
        "--yes-demo-data",
        action="store_true",
        help="Required: confirms you want sample ('Namuna') businesses in this database.",
    )
    parser.add_argument(
        "--owner-phone",
        default=DEFAULT_DEMO_OWNER_PHONE,
        help=f"E.164 phone of the account that owns the demo businesses (default {DEFAULT_DEMO_OWNER_PHONE}).",
    )
    parser.add_argument(
        "--opening-stock",
        type=int,
        default=DEFAULT_OPENING_STOCK,
        help="Units opened for each offering that has no stock balance yet.",
    )
    args = parser.parse_args(argv)

    if not args.yes_demo_data:
        print("Refusing to run without --yes-demo-data.", file=sys.stderr)
        return 2
    if not _E164.fullmatch(args.owner_phone):
        print("--owner-phone must be E.164, e.g. +998900000002.", file=sys.stderr)
        return 2
    if args.opening_stock < 0:
        print("--opening-stock cannot be negative.", file=sys.stderr)
        return 2

    engine = get_engine()
    if engine is None:
        print("Database is not configured.", file=sys.stderr)
        return 1

    with Session(engine) as session:
        report = seed_demo_catalog(
            session,
            owner_phone_e164=args.owner_phone,
            opening_stock=args.opening_stock,
        )
        session.commit()

    print(json.dumps(report.to_public_dict(), indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
