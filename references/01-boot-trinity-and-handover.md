# 01 — Boot Protocol, Multi-Workspace Hierarchy, Trinity Memory & Handover

## 1. Pointer `.locomo` (Root Workspace or Subproject)
Always keep `.locomo` as a **JSON file** (never a directory — prevents collision with `cli/locomo.py`).

Required keys:
- `project_code` (max 50 chars for PostgreSQL `os_projects` PK compatibility; `[A-Za-z0-9][A-Za-z0-9._-]*`)
- `project_name`
- `wsl_path` / `windows_path`
- `gateway_url` (default `"http://127.0.0.1:8000"`)

Optional multi-workspace & isolation keys (aligning 1:1 with `os_projects`):
- `project_role`: `"standalone"` (default) | `"workspace"` | `"subproject"`
- `parent_project_code`: parent workspace code (required iff `project_role == "subproject"`; `null` for `standalone`/`workspace`)
- `workspace_root`: normalized absolute root path shared by a workspace and its subprojects
- `context_boundary`: `{ "cross_project_read": false, "cross_project_write": false }` (zero-bleed default)
- `mode`: `"portable"` or `"cognitive"`

## 2. Multi-Workspace & Multi-Project Topology
One `locomo.agent` instance manages multiple workspaces and multiple projects per workspace using `os_projects`:
- **Workspace root** (`project_role: "workspace"`, `parent_project_code: null`) — groups related repos/modules (e.g., `locomo-factory`).
- **Subproject** (`project_role: "subproject"`, `parent_project_code: "<workspace>"`) — isolated memory, cortex, locks, and changelog under its own `project_code`.
- **Standalone** (`project_role: "standalone"`, `parent_project_code: null`) — independent single-repo project.
- **Full OS inspection APIs:** `GET /project/workspaces` (list workspaces + subproject counts) and `GET /project/tree/{workspace_code}` (cycle-safe recursive tree).
- **Zero-Bleed Rule:** Membership, memory queries, and file locks stay scoped to each `project_code` unless explicitly authorized by `context_boundary` / Policy Kernel.

## 3. 3-Tier Brain Resolution
1. **Gateway API (Full OS):** `POST http://127.0.0.1:8000/project/ensure` (or `GET /memory/cortex?project_code={code}`). Running `locomo ensure` auto-syncs `.locomo`/`AGENTS.md` versions and triggers host-side Graphify scan + `.docs/**/*.md` DocSection sync. Keep DEV (`:8100`) and LIVE (`:8000`) tokens strictly separated.
2. **Global Home (Driverless):** `~/.locomo.agent/docs/{code}/`
3. **Sandbox Fallback:** `.docs/.locomo/` inside the workspace when out-of-workspace FS access is blocked.

## 4. Trinity Pattern Memory (Full OS vs Driverless Mode)
- **`id.json` (Trinity 1 — Identity, Hierarchy & Guardrails):**
  - **Driverless Mode:** Required/recommended per-project SSoT under `~/.locomo.agent/docs/{code}/id.json` (or `.docs/.locomo/id.json`).
  - **Full OS v12.5 (`:8000` ONLINE):** Optional offline cache; PostgreSQL `os_projects` is the canonical SSoT (`identity_source: "os_projects"`).
- **`cortex.json` (Trinity 2):** `version: "12.5"`, `current_phase` (`TRIAGE|THINK|SYNC|ACT|REFLECT`), `active_tasks`, `status`, `last_agent`, `last_updated`.
- **`FPLAN-*.md` (Trinity 3):** Stepwise implementation plan created before `ACT` on `FACTORY`/`ARCHITECTURAL` tasks. Always place under `~/.locomo.agent/docs/{code}/fplans/` (brain home) or `.docs/fplans/` (workspace) — never create a non-dot root `fplans/` folder.
- **`changelog.md`:** Append-only progress, API/DB contract deltas, and `next_step`.
- **`error-traces.log`:** Root-cause log preventing repeated mistakes across sessions.

## 5. Handover Checklist
Before ending a session or switching agents:
- Update `cortex.json` (`current_phase`, `active_tasks`, `last_agent`, `last_updated`).
- Append 1 verified line to `changelog.md` (with `X-Agent-Name` if using Gateway).
- Log unresolved errors or circuit-breaker triggers in `error-traces.log`.
