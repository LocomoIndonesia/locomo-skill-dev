---
name: locomo-workflow-boot-handover
description: Boot protocol via .locomo JSON pointer, 3-tier brain resolution, Trinity Memory (id.json/cortex.json/fplans), and drift-free handover across AI coding agents.
risk: safe
source: locomo_skill_dev
---

# Locomo Workflow: Boot & Multi-Agent Handover

## When to Use
- Starting a fresh chat session in a repository with `.locomo`
- Switching between Cursor, Claude Code, Antigravity, Codex, or OpenCode
- Resolving cortex state across Gateway `:8000`, `~/.locomo.agent/docs/`, or `.docs/.locomo/`

## Do NOT Use
- Creating a directory named `.locomo/` at project root (conflicts with `cli/locomo.py`)
- Writing project cortex/changelog files into Windows Mirror `C:\Users\<user>\.locomo.agent\docs\` when WSL2 SSoT is active

## The Iron Law
```
Read `.locomo` -> probe `http://127.0.0.1:8000/memory/cortex?project_code={code}` -> fallback `~/.locomo.agent/docs/{code}/` -> sandbox fallback `.docs/.locomo/`.
Always update `cortex.json` and append `changelog.md` before handover.
```

## Steps
1. Resolve `project_code`, `project_role` (`standalone` | `workspace` | `subproject`), `parent_project_code`, `workspace_root`, and `context_boundary` from `.locomo` (keep `cross_project_read/write: false` unless explicitly granted).
2. Sync state:
   - **Full OS (`:8000` LIVE / `:8100` DEV):** Run `locomo ensure` / `POST /project/ensure` (`os_projects` is identity SSoT; auto-syncs `.locomo`/`AGENTS.md` versions and triggers host-side Graphify scan + `.docs/**/*.md` DocSection sync; keep DEV/LIVE tokens separated).
   - **Driverless Mode (OFFLINE):** sync `id.json`, `cortex.json`, latest `changelog.md`, and `error-traces.log`.
3. Emit concise Boot Report `[OS_MODE: COGNITIVE v12.5]` including `Role/Parent` when part of a multi-project workspace.
4. Before finishing, update `cortex.json` (`current_phase`, `active_tasks`, `last_agent`) and append 1 verified line to `changelog.md`.
