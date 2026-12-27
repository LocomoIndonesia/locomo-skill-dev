# 02 — Task-Value Gating & Portable SDLC Roles

## Task-Value Gating Matrix
| Lane | Signals | Flow | Mandatory Gates |
| :--- | :--- | :--- | :--- |
| `VIBE` | Single-file tweak, Q&A, no DB/auth/deploy | Execute directly | `[DESTRUCTIVE_GATE]` only if triggered |
| `FACTORY` | Multi-file feature/bugfix, API integration | `THINK -> SYNC -> ACT -> REFLECT` | `[START_APPROVAL]` if wide impact + verification |
| `ARCHITECTURAL` | Schema migration, auth/security, core refactor, prod deploy | Full 4 phases + `FPLAN-*.md` + >=3 edge cases | `[START_APPROVAL]`, `[DESTRUCTIVE_GATE]`, `[MERGE_APPROVAL]` |

## Portable Roles (Loaded On-Demand)
See **`roles/_matrix.md`** for the full lane-to-role matrix, skill pulls per role, and mandatory Exit Gate Checklists (`architect`, `dba`, `coder-fixer`, `uiux-developer`, `tester-qa`, `security-auditor`, `performance-auditor`, `reviewer-release`).
