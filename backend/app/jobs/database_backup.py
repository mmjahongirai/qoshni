"""Copy every application table to one file, and load such a file into an empty database.

Usage (from ``backend/``)::

    python -m app.jobs.database_backup save <folder> [--keep <number>]
    python -m app.jobs.database_backup restore <file.zip>

``save`` only reads the database in ``QOSHNI_DATABASE_URL``. ``restore`` writes to
``QOSHNI_RESTORE_DATABASE_URL``, which must be another database, migrated to the same
Alembic revision and without accounts.

``save`` takes whatever tables the database has and needs nothing else from this
application, so a copy of this one file can run daily on another computer.

The file holds phone numbers and addresses in readable form. Keep it private and out of
the repository. Files in object storage (photos, documents) are not part of it.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
import zipfile
from datetime import UTC, datetime
from pathlib import Path

import psycopg
from psycopg import sql
from sqlalchemy.engine import make_url

_FORMAT = 1
_REVISION_TABLE = "alembic_version"


class BackupError(RuntimeError):
    """The backup or restore was refused or did not match."""


def _connect(url: str) -> psycopg.Connection:
    plain = make_url(url).set(drivername="postgresql").render_as_string(hide_password=False)
    return psycopg.connect(plain, connect_timeout=30)


def _place(url: str) -> tuple[str | None, int, str | None, str | None]:
    parsed = make_url(url)
    # The user name tells Supabase projects apart behind one pooler address.
    return parsed.host, parsed.port or 5432, parsed.database, parsed.username


def _tables(connection: psycopg.Connection) -> list[str]:
    rows = connection.execute(
        "SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename"
    ).fetchall()
    return [name for (name,) in rows if name != _REVISION_TABLE]


def _tables_parents_first(connection: psycopg.Connection) -> list[str]:
    from app.db import models  # noqa: F401 (registers the tables)
    from app.db.base import Base

    ordered = [table.name for table in Base.metadata.sorted_tables]
    differing = sorted(set(_tables(connection)) ^ set(ordered))
    if differing:
        raise BackupError(f"Tables do not match this code: {', '.join(differing)}")
    return ordered


def _revision(connection: psycopg.Connection) -> str:
    rows = connection.execute("SELECT version_num FROM public.alembic_version").fetchall()
    if len(rows) != 1:
        raise BackupError("The database has no single Alembic revision.")
    return rows[0][0]


def _count(connection: psycopg.Connection, table: str) -> int:
    query = sql.SQL("SELECT count(*) FROM public.{}").format(sql.Identifier(table))
    return connection.execute(query).fetchone()[0]


def _columns(connection: psycopg.Connection, table: str) -> list[str]:
    rows = connection.execute(
        "SELECT column_name FROM information_schema.columns "
        "WHERE table_schema = 'public' AND table_name = %s ORDER BY ordinal_position",
        (table,),
    ).fetchall()
    return [name for (name,) in rows]


def _copy(table: str, columns: list[str], direction: str) -> sql.Composed:
    return sql.SQL("COPY public.{} ({}) {}").format(
        sql.Identifier(table),
        sql.SQL(", ").join(map(sql.Identifier, columns)),
        sql.SQL(direction),
    )


def save(url: str, folder: Path) -> Path:
    folder.mkdir(parents=True, exist_ok=True)
    taken_at = datetime.now(UTC)
    target = folder / f"qoshni-{taken_at:%Y%m%d-%H%M%S}.zip"
    unfinished = target.with_suffix(".part")
    try:
        with _connect(url) as connection, zipfile.ZipFile(
            unfinished, "w", zipfile.ZIP_DEFLATED
        ) as archive:
            # One snapshot for all tables; the server refuses any write.
            connection.isolation_level = psycopg.IsolationLevel.REPEATABLE_READ
            connection.read_only = True
            tables = {}
            for table in _tables(connection):
                columns = _columns(connection, table)
                tables[table] = {"columns": columns, "rows": _count(connection, table)}
                with (
                    archive.open(f"data/{table}", "w", force_zip64=True) as output,
                    connection.cursor().copy(_copy(table, columns, "TO STDOUT")) as copy,
                ):
                    for block in copy:
                        output.write(block)
            manifest = {
                "format": _FORMAT,
                "taken_at": taken_at.isoformat(),
                "revision": _revision(connection),
                "tables": tables,
            }
            archive.writestr("manifest.json", json.dumps(manifest, indent=1))
        unfinished.replace(target)
    finally:
        unfinished.unlink(missing_ok=True)
    return target


def remove_old(folder: Path, keep: int) -> None:
    """Delete all but the newest backups; the names sort by date."""
    pattern = "[0-9]" * 8 + "-" + "[0-9]" * 6
    for old in sorted(folder.glob(f"qoshni-{pattern}.zip"))[:-keep]:
        old.unlink()


def _live_url() -> str:
    url = os.environ.get("QOSHNI_DATABASE_URL", "")
    if url:
        return url
    from app.core.config import get_settings

    configured = get_settings().database_url
    return configured.get_secret_value() if configured else ""


def _positive(value: str) -> int:
    number = int(value)
    if number < 1:
        raise argparse.ArgumentTypeError("must be at least 1")
    return number


def restore(url: str, source: Path) -> dict[str, int]:
    """Load everything in one transaction; nothing is kept unless every count matches."""
    with zipfile.ZipFile(source) as archive, _connect(url) as connection:
        if archive.testzip() is not None:
            raise BackupError("The backup file is damaged.")
        manifest = json.loads(archive.read("manifest.json"))
        if manifest["format"] != _FORMAT:
            raise BackupError("Unknown backup format.")
        if manifest["revision"] != _revision(connection):
            raise BackupError(f"Migrate the empty database to {manifest['revision']} first.")
        tables = _tables_parents_first(connection)
        if set(tables) != set(manifest["tables"]):
            raise BackupError("The backup holds other tables.")
        if _count(connection, "users"):
            raise BackupError("The target database already has accounts.")
        # Migrations put a few rows in (categories); the backup has its own.
        connection.execute(
            sql.SQL("TRUNCATE {}").format(
                sql.SQL(", ").join(sql.Identifier("public", table) for table in tables)
            )
        )
        counts = {}
        for table in tables:
            entry = manifest["tables"][table]
            with (
                archive.open(f"data/{table}") as data,
                connection.cursor().copy(_copy(table, entry["columns"], "FROM STDIN")) as copy,
            ):
                while block := data.read(1 << 16):
                    copy.write(block)
            counts[table] = _count(connection, table)
            if counts[table] != entry["rows"]:
                raise BackupError(f"Row count differs in {table}.")
            _continue_numbering(connection, table)
        return counts


def _continue_numbering(connection: psycopg.Connection, table: str) -> None:
    for column in _columns(connection, table):
        sequence = connection.execute(
            "SELECT pg_get_serial_sequence(%s, %s)", (f"public.{table}", column)
        ).fetchone()[0]
        if sequence:
            connection.execute(
                sql.SQL("SELECT setval(%s, coalesce(max({}), 0) + 1, false) FROM public.{}").format(
                    sql.Identifier(column), sql.Identifier(table)
                ),
                (sequence,),
            )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Back up or restore the QO'SHNI database.")
    commands = parser.add_subparsers(dest="command", required=True)
    saving = commands.add_parser("save")
    saving.add_argument("folder", type=Path)
    saving.add_argument("--keep", type=_positive, help="Then delete all but this many backups.")
    commands.add_parser("restore").add_argument("file", type=Path)
    args = parser.parse_args(argv)

    source_url = _live_url()
    try:
        if args.command == "save":
            if not source_url:
                raise BackupError("QOSHNI_DATABASE_URL is not set.")
            print(f"Saved {save(source_url, args.folder)}")
            if args.keep:
                remove_old(args.folder, args.keep)
        else:
            target_url = os.environ.get("QOSHNI_RESTORE_DATABASE_URL", "")
            if not target_url:
                raise BackupError("QOSHNI_RESTORE_DATABASE_URL is not set.")
            if source_url and _place(source_url) == _place(target_url):
                raise BackupError("The target is the live database.")
            counts = restore(target_url, args.file)
            print(f"Restored {sum(counts.values())} rows in {len(counts)} tables.")
    except BackupError as error:
        print(error, file=sys.stderr)
        return 1
    except psycopg.Error as error:
        # The full text can hold the address or a row's values.
        print(f"Database error: {type(error).__name__}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
