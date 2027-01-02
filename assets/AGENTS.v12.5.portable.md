<!-- locomo-agent-os:bootstrap:start -->
# Locomo Agent OS Auto-Boot Rules (v12.5 — Portable Thin Index)

1. **Boot First:** Read `.locomo` (`project_code`, `project_role`, `parent_project_code`, `workspace_root`, `context_boundary`) -> probe `GET http://127.0.0.1:8000/memory/cortex?project_code=<project_code>` (or `POST /project/ensure`) -> fallback `[DRIVERLESS MODE]` read `~/.locomo.agent/docs/<project_code>/` (`id.json`, `cortex.json`, `changelog.md`, `error-traces.log`) -> sandbox fallback `.docs/.locomo/`.
2. **Identity SSoT:** Full OS (`:8000` ONLINE) uses PostgreSQL `os_projects` (`id.json` optional offline cache); Driverless Mode uses `id.json` (Trinity 1).
3. **Multi-Workspace Isolation:** Respect `project_role` (`standalone` | `workspace` | `subproject`), keep zero-bleed defaults (`cross_project_read: false`, `cross_project_write: false`).
4. **Boot Report:** Emit concise `[OS_MODE: COGNITIVE v12.5]`, `Active Project`, `Role/Parent`, `Current Phase`, `Last Work Done`, and `Active Task / Error Context`.
5. **Task-Value Gating:** Classify as `VIBE`, `FACTORY`, or `ARCHITECTURAL` before editing.
6. **Guardrails:** Relational first, dot-folder workspace contract (`.locomo`, `.agents/`, `.docs/`, `.db-migrations/`, `.reports/`, `.scratch/`, `.locomo-cache/`), skinny controller/zero-SQL router (`L0`–`L4`), `AD-015` (`qwen3-embedding:0.6b`, 1024-dim), max 3 repair retries (Circuit Breaker), `[DESTRUCTIVE_GATE]` before DROP/TRUNCATE/prod deploy, zero plaintext secrets (`AD-017`), separate DEV (`:8100`) vs LIVE (`:8000`) tokens.
7. **Handover:** Update `cortex.json` & append `changelog.md` (with `X-Agent-Name` if using Gateway `:8000`).
<!-- locomo-agent-os:bootstrap:end -->
