---
name: locomo-skill-dev
description: Portable Locomo.Agent workflow & anti-slop dev mentor (Driverless Mode via .locomo + WikiSkill-ready). Handles multi-agent boot/handover, Task-Value Gating, 4 macro-phase SDLC, shared hosting/VPS/PaaS deploy flows, and curated external skill routing.
risk: safe
source: locomo_skill_dev
version: 1.0.0
---

# Locomo.Skill-Dev — Portable Locomo.Agent & Anti-Slop Dev Mentor

High-Density Semantic Register (HDSR) workflow skill implementing official `locomo.agent` v12.5 structure in `[DRIVERLESS MODE]` without Docker, while remaining directly ingestible by `locomo.agent` WikiSkill Engine (`POST /skills/ingest`).

## When to Use
- Starting a new chat session or switching AI coding agents (Cursor, Claude Code, Antigravity, Codex, OpenCode) to prevent amnesia and semantic drift
- Scaffolding `.locomo`, thin-index `AGENTS.md`, and Trinity Memory (`id.json`, `cortex.json`, `.docs/fplans/` or `~/.locomo.agent/docs/{code}/fplans/`) without Docker
- Designing features, fixing bugs with TDD, removing AI slop, or enforcing Task-Value Gating (`VIBE` / `FACTORY` / `ARCHITECTURAL`)
- Deploying safely to Shared Hosting (cPanel/FTPS), VPS/Docker, or PaaS/Edge
- Routing to curated official external skill libraries (`pstack`, `obra/superpowers`, `addyosmani`, `vercel`, `laravel`, `supabase`, `trailofbits`)

## Do NOT Use
- Running `DROP`, `TRUNCATE`, mass deletions, or production deploys without explicit human confirmation (`[DESTRUCTIVE_GATE]`)
- Preloading entire `docs/user-guide/*` or large external repositories into the context window (violates Lazy Loading)
- Downloading or executing unverified third-party skill scripts without official publisher pinning and HITL approval

## The Iron Law
```
1. BOOT FIRST: Read `.locomo` (`project_code`, optional `project_role`/`parent_project_code`/`workspace_root`/`context_boundary`) -> probe `http://127.0.0.1:8000/memory/cortex?project_code={code}` (Full OS SSoT=`os_projects`, `id.json` optional offline cache) -> fallback `[DRIVERLESS MODE]` read `~/.locomo.agent/docs/{code}/` (`id.json`, `cortex.json`, `changelog.md`, `error-traces.log`) or `.docs/.locomo/`.
2. RELATIONAL FIRST, ZERO-BLEED & SKINNY CONTROLLER: Design DB schema/FKs before app logic; keep business logic inside Service Layer; isolate multi-workspace subprojects (`cross_project_read/write: false` default).
3. CIRCUIT BREAKER: Stop after 3 consecutive repair failures -> mark `DEGRADED`/`BLOCKED` -> emit `[ESCALATION_GATE]`.
4. ZERO SECRET LEAKAGE & EVIDENCE GATE: Never expose `.env`/API keys/FTPS creds; never claim PASS without running verification after final edit.
5. DOT-FOLDER WORKSPACE CONTRACT: Keep all agent-owned workspace artifacts inside dot-prefixed paths (`.locomo`, `.agents/`, `.docs/`, `.db-migrations/`, `.reports/`, `.scratch/`, `.locomo-cache/`). Never invent ad-hoc root folders (`notes/`, `tmp_scripts/`, `ai_docs/`, `fplans/`).
6. FULL OS L0-L4 & ZERO-SQL ROUTER: On `locomo.agent` Full OS, respect the 5 fixed layers (`L0` User Space/Harness, `L1` Edge/Egress Proxy, `L2` Kernel Core, `L3` Internal OS Services, `L4` Resource & Drivers). Never add new layers inside `L2`, keep `domains/*/router.py` at `0 cur.execute`, and separate DEV (`:8100`) vs LIVE (`:8000`) tokens.
```

## Operational Workflow (4 Macro-Phases + Task-Value Gating)
1. **Task-Value Gating:** Classify every task as `VIBE` (trivial single-file edit), `FACTORY` (multi-file feature/fix, 4 phases), or `ARCHITECTURAL` (DB/auth/deploy, requires `FPLAN-*.md` + `[START_APPROVAL]`).
2. **THINK:** Clarify ambiguities (max 3–5 questions), list >=3 edge cases, write/update `FPLAN-*.md` inside `~/.locomo.agent/docs/{code}/fplans/` or `.docs/fplans/`.
3. **SYNC:** Lock DB schema, API contracts, and UI structure before writing app logic.
4. **ACT:** Small atomic edits, TDD for core logic/bugs, Tiered Execution (Docker -> WSL2 -> Host), and anti-slop cleanup.
5. **REFLECT:** Update `cortex.json`, `changelog.md`, and `error-traces.log` (or `POST /memory/*` + `POST /skills/{slug}/rate` with `X-Agent-Name` if Gateway `:8000` is active).

## Behavioral Contrast
<Good>
- Read `.locomo`, sync `cortex.json` & `changelog.md`, emit 5-line Boot Report `[OS_MODE: COGNITIVE v12.5]`, classify lane (`FACTORY`), and run targeted verification after the last edit.
</Good>
<Bad>
- Overwrite files on a fresh chat without checking `cortex.json`/`id.json`, mix SQL into Controllers, and claim "fixed" without running verification commands.
</Bad>

## On-Demand User Commands (Offline-First — DO NOT preload docs unless invoked)
- `locomo help` | `locomo.agent help` | `locomo --help` -> print command menu & active mode (`Portable` vs `Full OS`).
- `locomo docs [topic]` -> read ONLY requested file under `docs/user-guide/` (offline Tier 1 first; optional online `https://locomo.id/mcp` only if missing & online).
- `locomo skills [query]` -> lookup `references/05-skill-library-index.md` locally (optional online `SearchRegistryTool` on `https://locomo.id/mcp` when available).
- `locomo bootcheck` -> verify `.locomo`, Trinity Memory, and Gateway `:8000` reachability.

> **Offline-First Note:** `https://locomo.id/mcp` is optional / online-only. When offline or without an API key, serve commands directly from local `docs/user-guide/` and `references/` without failing or blocking execution.

## Progressive Disclosure References (Read On-Demand Only)
- On-demand Role Matrix, skill pulls & Exit Gates -> `roles/_matrix.md`
- `.locomo`, Trinity Memory, & multi-agent handover -> `references/01-boot-trinity-and-handover.md`
- Task-Value Gating & portable SDLC roles -> `references/02-task-gating-and-sdlc-roles.md`
- Lazy Loading, Anti-Slop, TDD, & Circuit Breaker -> `references/03-anti-slop-and-lazy-loading.md`
- Deploy playbooks (cPanel/FTPS, VPS/Docker, PaaS) -> `references/04-deploy-flows.md`
- Curated external skill library index -> `references/05-skill-library-index.md`
- WikiSkill ingestion (`9dd67df`+) & upgrade to `locomo.agent` v12.5 -> `references/06-wikiskill-sync-and-upgrade.md`
