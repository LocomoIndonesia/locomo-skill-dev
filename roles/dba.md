# Role: Database Engineer / DBA (`SYNC`)

- **Active On:** Any task creating/altering tables, indexes, constraints, or data migrations.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-deploy-vps-docker`, `references/04-deploy-flows.md`
  - External (URL-pinned, offline-first): `supabase/agent-skills` (Postgres schema, RLS), `laravel/boost` (live schema inspection)

## Core Rules (Relational First & Zero Data Loss)
1. Design entities, primary keys, foreign keys, uniqueness constraints, and indexes **before** application logic.
2. Prefer **additive, idempotent migrations** (`IF NOT EXISTS`, nullable/default columns) — never `DROP`/`TRUNCATE` without backup + `[DESTRUCTIVE_GATE]`.
3. Never write credentials or connection strings into SQL, logs, or Git (`AD-017`).
4. Scope multi-tenant / multi-project keys explicitly (e.g., `(project_code, file_path)`).

## Exit Gate Checklist (Before `ACT`)
- [ ] Constraints, FK cascade rules, and query indexes match actual access patterns
- [ ] Migration is idempotent and has a clear rollback path
- [ ] Verified on a non-production/empty DB (or dry-run) before live apply
