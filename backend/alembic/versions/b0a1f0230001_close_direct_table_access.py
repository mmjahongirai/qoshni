"""Close direct API access to application tables.

Supabase serves every table in ``public`` through its REST API and grants the
``anon`` and ``authenticated`` roles full access by default. Only this backend
may read or write the tables, so those grants are removed and row-level
security is enabled with no policies. The backend owns the tables, and row-level
security does not apply to the owner.

PostgreSQL only. The Supabase roles are skipped where they do not exist.

Revision ID: b0a1f0230001
Revises: b0a1f0220001
Create Date: 2026-12-22 22:00:00.000000
"""

from typing import Sequence, Union

from alembic import op

revision: str = "b0a1f0230001"
down_revision: Union[str, Sequence[str], None] = "b0a1f0220001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

# Tables owned by someone else (extensions) are left alone.
_SET_ROW_SECURITY = """
DO $$
DECLARE
    target record;
BEGIN
    FOR target IN
        SELECT c.relname
        FROM pg_class c
        JOIN pg_namespace n ON n.oid = c.relnamespace
        WHERE n.nspname = 'public'
          AND c.relkind IN ('r', 'p')
          AND pg_get_userbyid(c.relowner) = current_user
    LOOP
        EXECUTE format('ALTER TABLE public.%I {action} ROW LEVEL SECURITY', target.relname);
    END LOOP;
END
$$
"""

# The default privileges cover tables that later migrations create.
_REVOKE_OUTSIDE_ROLES = """
DO $$
DECLARE
    outside_role text;
BEGIN
    FOR outside_role IN
        SELECT rolname FROM pg_roles WHERE rolname IN ('anon', 'authenticated')
    LOOP
        EXECUTE format('REVOKE ALL ON ALL TABLES IN SCHEMA public FROM %I', outside_role);
        EXECUTE format('REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM %I', outside_role);
        EXECUTE format(
            'ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES FROM %I',
            outside_role
        );
        EXECUTE format(
            'ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON SEQUENCES FROM %I',
            outside_role
        );
    END LOOP;
END
$$
"""


def upgrade() -> None:
    if op.get_context().dialect.name != "postgresql":
        return
    # Fail instead of queueing behind a long transaction and blocking the app.
    op.execute("SET LOCAL lock_timeout = '10s'")
    op.execute(_REVOKE_OUTSIDE_ROLES)
    op.execute(_SET_ROW_SECURITY.replace("{action}", "ENABLE"))


def downgrade() -> None:
    """Turn row-level security off. The outside grants are not given back."""
    if op.get_context().dialect.name != "postgresql":
        return
    op.execute("SET LOCAL lock_timeout = '10s'")
    op.execute(_SET_ROW_SECURITY.replace("{action}", "DISABLE"))
