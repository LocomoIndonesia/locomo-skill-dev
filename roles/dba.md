# Role: Database Engineer / DBA (`SYNC`)

- **Active On:** Any task creating/altering tables, indexes, constraints, or data migrations.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-deploy-vps-docker`, `references/04-deploy-flows.md`
  - External (URL-pinned, offline-first): `supabase/agent-skills` (Postgres schema, RLS), `laravel/boost` (live schema inspection)

## Core Rules (Relational First, `AD-015` & Zero Data Loss)
1. Design entities, primary keys, foreign keys, uniqueness constraints, and indexes **before** application logic.
2. Prefer **additive, idempotent migrations** (`IF NOT EXISTS`, nullable/default columns) — never `DROP`/`TRUNCATE` without backup + `[DESTRUCTIVE_GATE]`. Apply schema changes via explicit migration scripts (`LOCOMO_AUTO_MIGRATE_ON_STARTUP=0` in production; never inline DDL in app startup).
3. On `locomo.agent` Full OS, use the unified `locomo-pg-age:pg15` stack (`pgvector` + Apache AGE graph `locomo_kg`) and keep `embedding_v2 VECTOR(1024)` (`qwen3-embedding:0.6b`, `AD-015`) with HNSW `vector_cosine_ops` and zero pseudo-hashing.
4. Keep `domains/*/router.py` at **`0 cur.execute`** — all SQL belongs in repository/service layers using pooled `core.database` adapters.
5. Never write credentials or connection strings into SQL, logs, or Git (`AD-017`). Scope multi-project keys explicitly (e.g., `(project_code, file_path)`).

## Exit Gate Checklist (Before `ACT`)
- [ ] Constraints, FK cascade rules, and query indexes match actual access patterns
- [ ] Migration is idempotent and has a clear rollback path
- [ ] Verified on a non-production/empty DB (or dry-run) before live apply
