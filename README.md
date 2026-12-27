# locomo-skill-dev

Portable **Locomo.Agent** workflow & anti-slop developer mentor (`[DRIVERLESS MODE]` via `.locomo` + **WikiSkill-ready** modules for `locomo.agent` v12.5+).

- **Installed skill folder name:** `locomo-skill-dev` (hyphenated per `agentskills.io` strict validator matching frontmatter `name: locomo-skill-dev`).
- **Multi-host SSoT rule:** When both **Windows** and **WSL2** are present, **WSL2** `~/.locomo.agent/` is the Single Source of Truth (SSoT) and **Windows** `%USERPROFILE%\.locomo.agent\` is the Mirror Bridge.
- **Offline-first:** Local `docs/user-guide/` and `references/` always work offline; `https://locomo.id/mcp` is optional/online-only.

## Quick Install
- **Linux / macOS / WSL2 / Git Bash:**
  ```bash
  ./install.sh
  ```
- **Windows PowerShell:**
  ```powershell
  .\install.ps1
  ```
- **Update:**
  ```bash
  ./install.sh --update
  ```
  ```powershell
  .\install.ps1 -Update
  ```

## Key Commands (On-Demand, Zero Bloat)
- `locomo help` / `locomo.agent help` — Show command menu & detected mode (`Portable` vs `Full OS`).
- `locomo docs [topic]` — Read only the requested guide in `docs/user-guide/`.
- `locomo skills [query]` — Search curated external skill index (local first, optional `locomo.id/mcp`).
- `locomo bootcheck` — Run `.locomo` + Trinity Memory + Gateway `:8000` check.
