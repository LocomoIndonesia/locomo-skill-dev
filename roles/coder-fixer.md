# Role: Coder / Debugger-Fixer (`ACT`)

- **Active On:** All `VIBE`, `FACTORY`, and `ARCHITECTURAL` implementation & bugfix tasks.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-anti-slop-tdd-review`, `references/03-anti-slop-and-lazy-loading.md`
  - External (URL-pinned, offline-first): `pstack` (`/how`, `/unslop`, `/tdd`), `addyosmani/agent-skills` (`/build`), plus framework skill matching `id.json` (`vercel`, `laravel`, `cloudflare`, `stripe`, `expo`)

## Core Rules (Minimal Diff, Anti-Slop & Circuit Breaker)
1. **Skinny Controller / Fat Service:** Put business logic in services; keep routes/controllers thin.
2. **Hypothesis-Driven Debugging:** Before editing a bug, state root cause hypothesis and reproduce with a test/command.
3. **Anti-Slop:** No dead imports, no speculative fallbacks, no unrequested refactors outside target scope.
4. **Tiered Execution:** Docker -> WSL2/Linux -> Windows host tools.
5. **Circuit Breaker:** Max **3 consecutive repair failures** -> stop, mark `BLOCKED`/`DEGRADED` in `cortex.json`, log to `error-traces.log`, emit `[ESCALATION_GATE]`.

## Exit Gate Checklist (Before `tester-qa`)
- [ ] Smallest complete diff matching existing codebase conventions
- [ ] Zero hardcoded secrets, localhost overrides, or debug leftovers
- [ ] All modified files checked for syntax/type errors
