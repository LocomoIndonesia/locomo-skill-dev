# On-Demand Role Matrix (`locomo-skill-dev`)

> **Anti-Context-Rot Rule:** DO NOT load all role files at startup. Read ONLY the role file(s) required for the active lane and phase.

## Lane -> Active Roles
| Lane | Active Roles (in order) | Mandatory Gates |
| :--- | :--- | :--- |
| **`VIBE`** *(trivial 1-file)* | `coder-fixer` (inline, no extra role load needed) | `[DESTRUCTIVE_GATE]` if triggered |
| **`FACTORY`** *(standard multi-file)* | `architect` -> `dba` *(if DB)* -> `coder-fixer` / `uiux-developer` *(if UI)* -> `tester-qa` -> `reviewer-release` | Verification after final edit |
| **`ARCHITECTURAL`** *(DB/auth/core/prod)* | `architect` -> `dba` -> `coder-fixer` / `uiux-developer` -> `tester-qa` -> `security-auditor` -> `performance-auditor` *(if hot path)* -> `reviewer-release` | `[START_APPROVAL]`, `[DESTRUCTIVE_GATE]`, `[MERGE_APPROVAL]` |

## Role Playbooks & Primary Skill Pulls
| Role File | Macro-Phase | Primary Internal Module | External Official Reference (Optional, On-Demand) |
| :--- | :--- | :--- | :--- |
| `roles/architect.md` | `THINK` | `locomo-workflow-boot-handover` | `obra/superpowers`, `mattpocock/skills` (`grill-me`), `gstack` |
| `roles/dba.md` | `SYNC` | `locomo-deploy-vps-docker` | `supabase/agent-skills`, `laravel/boost` |
| `roles/coder-fixer.md` | `ACT` | `locomo-anti-slop-tdd-review` | `pstack` (`/how`, `/unslop`, `/tdd`), `addyosmani/agent-skills` |
| `roles/uiux-developer.md` | `SYNC`/`ACT` | `locomo-anti-slop-tdd-review` | `anthropics/skills` (`frontend-design`), `vercel-labs/agent-skills` |
| `roles/tester-qa.md` | `ACT`/`REFLECT` | `locomo-anti-slop-tdd-review` | `pstack` (`/tdd`), `obra/superpowers`, `vercel-labs/agent-skills` (`agent-browser`) |
| `roles/security-auditor.md` | `REFLECT` | `locomo-deploy-shared-hosting-ftps` / `vps-docker` | `trailofbits/skills`, `better-auth/skills`, `supabase/agent-skills` (RLS) |
| `roles/performance-auditor.md` | `REFLECT` | `locomo-anti-slop-tdd-review` | `vercel-labs/agent-skills` (`react-best-practices`), `laravel/boost` (N+1) |
| `roles/reviewer-release.md` | `REFLECT`/Deploy | `locomo-deploy-*` (Track A/B/C) | `pstack` (`/unslop`, `/reflect`), `addyosmani/agent-skills` (`/review`) |
