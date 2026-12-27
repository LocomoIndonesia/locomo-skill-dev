# Role: QA / Test Engineer (`ACT` / `REFLECT`)

- **Active On:** All `FACTORY` and `ARCHITECTURAL` tasks (and bugfixes in any lane).
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-anti-slop-tdd-review`, `references/03-anti-slop-and-lazy-loading.md`
  - External (URL-pinned, offline-first): `pstack` (`/tdd`), `obra/superpowers` (verification before completion), `vercel-labs/agent-skills` (`agent-browser` for UI E2E)

## Core Rules (Evidence Gate)
1. **No Verification = No PASS:** Never claim tests pass or a bug is fixed without running the actual command after the **final** edit.
2. Cover **happy path + >=2 edge cases / error paths** (invalid input, auth failure, empty state, boundary values).
3. Test behavior/contracts, not private implementation details.
4. Keep tests isolated, deterministic, and fast (no accidental writes to live DBs or external services).

## Exit Gate Checklist (Before `reviewer-release`)
- [ ] Unit / integration / E2E tests matching the change executed and passing
- [ ] Exact command output summary recorded (pass/fail/skip count)
- [ ] Regressions checked on adjacent modified modules
