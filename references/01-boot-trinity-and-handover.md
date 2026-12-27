# 01 — Boot Protocol, Trinity Memory & Multi-Agent Handover

## 1. Pointer `.locomo` (Root Workspace)
Always keep `.locomo` as a **JSON file** (never a directory — prevents collision with `cli/locomo.py`).

Required keys:
- `project_code` (lowercase hyphen/underscore identifier)
- `project_name`
- `wsl_path` / `windows_path`
- `gateway_url` (default `"http://127.0.0.1:8000"`)
- `mode` (`"portable"` or `"cognitive"`)

## 2. 3-Tier Brain Resolution
1. **Gateway API (Full OS):** `GET http://127.0.0.1:8000/memory/cortex?project_code={code}`
2. **Global Home (Driverless):** `~/.locomo.agent/docs/{code}/`
3. **Sandbox Fallback:** `.docs/.locomo/` inside the workspace when out-of-workspace FS access is blocked.

## 3. Trinity Pattern Memory
- **`id.json` (Trinity 1):** Identity, `tech_stack`, and hard `guardrails` (`GR-001`...).
- **`cortex.json` (Trinity 2):** `version: "12.5"`, `current_phase` (`TRIAGE|THINK|SYNC|ACT|REFLECT`), `active_tasks`, `status`, `last_agent`, `last_updated`.
- **`fplans/FPLAN-*.md` (Trinity 3):** Stepwise implementation plan created before `ACT` on `FACTORY`/`ARCHITECTURAL` tasks.
- **`changelog.md`:** Append-only progress, API/DB contract deltas, and `next_step`.
- **`error-traces.log`:** Root-cause log preventing repeated mistakes across sessions.

## 4. Handover Checklist
Before ending a session or switching agents:
- Update `cortex.json` (`current_phase`, `active_tasks`, `last_agent`, `last_updated`).
- Append 1 verified line to `changelog.md` (with `X-Agent-Name` if using Gateway).
- Log unresolved errors or circuit-breaker triggers in `error-traces.log`.
