"""A saved backup loads into an empty database and gives the same rows back."""

from __future__ import annotations

import os
import subprocess
import sys
import uuid
from pathlib import Path

import pytest
from alembic import command
from alembic.config import Config
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url

from app.core.config import get_settings
from app.db.base import Base
from app.jobs.database_backup import BackupError, main, remove_old, restore, save
from tests.test_payment_postgres import _URL, _seed, pytestmark as needs_postgres

_BACKEND_ROOT = Path(__file__).resolve().parents[1]


def _url(name: str) -> str:
    return make_url(_URL).set(database=name).render_as_string(hide_password=False)


@pytest.fixture
def databases(monkeypatch: pytest.MonkeyPatch):
    names = [f"qoshni_test_{uuid.uuid4().hex[:8]}" for _ in range(2)]
    server = create_engine(_URL, isolation_level="AUTOCOMMIT")
    config = Config()
    config.set_main_option("script_location", str(_BACKEND_ROOT / "alembic"))
    with server.connect() as connection:
        for name in names:
            connection.execute(text(f'CREATE DATABASE "{name}"'))
            monkeypatch.setenv("QOSHNI_DATABASE_URL", _url(name))
            get_settings.cache_clear()
            command.upgrade(config, "head")
    yield [_url(name) for name in names]
    with server.connect() as connection:
        for name in names:
            connection.execute(text(f'DROP DATABASE "{name}" WITH (FORCE)'))
    server.dispose()


def _content(url: str) -> dict[str, list[str]]:
    engine = create_engine(url)
    with engine.connect() as connection:
        content = {
            table.name: sorted(
                row for (row,) in connection.execute(text(f"SELECT t::text FROM {table.name} t"))
            )
            for table in Base.metadata.sorted_tables
        }
    engine.dispose()
    return content


@needs_postgres
def test_backup_comes_back_the_same(databases: list[str], tmp_path: Path) -> None:
    live, empty = databases
    engine = create_engine(live)
    _seed(engine)
    with engine.begin() as connection:
        connection.execute(text("UPDATE users SET phone_e164 = phone_e164"))
    engine.dispose()

    saved = save(live, tmp_path)
    restore(empty, saved)

    before = _content(live)
    assert before["users"] and before["consumer_orders"] and before["ledger_entries"]
    assert _content(empty) == before
    assert list(tmp_path.iterdir()) == [saved]
    with pytest.raises(BackupError, match="already has accounts"):
        restore(empty, saved)


@needs_postgres
def test_save_runs_without_the_application(databases: list[str], tmp_path: Path) -> None:
    live, empty = databases
    engine = create_engine(live)
    with engine.begin() as connection:
        connection.execute(text("CREATE TABLE added_later (id integer)"))
    engine.dispose()
    script = tmp_path / "database_backup.py"
    script.write_bytes((_BACKEND_ROOT / "app/jobs/database_backup.py").read_bytes())

    subprocess.run(
        [sys.executable, str(script), "save", str(tmp_path), "--keep", "1"],
        cwd=tmp_path,
        env={**os.environ, "QOSHNI_DATABASE_URL": live},
        check=True,
    )

    (saved,) = tmp_path.glob("*.zip")
    with pytest.raises(BackupError, match="other tables"):
        restore(empty, saved)


def test_only_the_newest_backups_are_kept(tmp_path: Path) -> None:
    names = [f"qoshni-2026010{day}-000000.zip" for day in range(1, 5)]
    for name in [*names, "qoshni-mine.zip"]:
        (tmp_path / name).touch()

    remove_old(tmp_path, 2)

    assert sorted(path.name for path in tmp_path.iterdir()) == [*names[2:], "qoshni-mine.zip"]


@needs_postgres
def test_restore_refuses_another_revision(databases: list[str], tmp_path: Path) -> None:
    live, empty = databases
    saved = save(live, tmp_path)
    engine = create_engine(empty)
    with engine.begin() as connection:
        connection.execute(text("UPDATE alembic_version SET version_num = 'older'"))
    engine.dispose()

    with pytest.raises(BackupError, match="Migrate"):
        restore(empty, saved)


def test_restore_never_targets_the_live_database(
    monkeypatch: pytest.MonkeyPatch, tmp_path: Path, capsys: pytest.CaptureFixture
) -> None:
    monkeypatch.setenv("QOSHNI_DATABASE_URL", "postgresql+psycopg://u:pw@db.example.com/app")
    monkeypatch.setenv("QOSHNI_RESTORE_DATABASE_URL", "postgresql://u:other@db.example.com:5432/app")
    get_settings.cache_clear()

    assert main(["restore", str(tmp_path / "x.zip")]) == 1
    output = capsys.readouterr()
    assert "live database" in output.err
    assert "pw" not in output.err + output.out
