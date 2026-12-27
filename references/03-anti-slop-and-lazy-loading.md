# 03 — Anti-Slop, Lazy Loading, TDD & Circuit Breaker

## Lazy Loading Protocol (Prevent Context Rot)
- **`THINK`:** Read only project index, targeted grep output, or top of 1 target file.
- **`SYNC`:** Read only relevant sections referenced in `THINK`.
- **`ACT`:** Edit only target files; do NOT re-read the entire repository.
- **`REFLECT`:** Review only `git diff` and verification output.

## Anti-Slop Rules
1. Never leave unused imports, dead stubs, speculative fallbacks, or vague `TODO` comments.
2. Never duplicate lint/formatting prose in `AGENTS.md` — delegate style to deterministic tools (`eslint`, `ruff`, `pint`, `prettier`).
3. Prefer smallest complete change matching existing repository conventions.

## TDD & Evidence Gate
- For bugfixes and core business logic: write/run a failing reproduction test first, apply the minimal fix, then verify green.
- **Evidence Gate:** Never report `PASS` or "fixed" without running the actual verification command after the last edit.

## Circuit Breaker (`MAX_RETRIES = 3`)
- After 3 consecutive failed repair attempts: stop looping, set `status: "BLOCKED"` (or `"DEGRADED"`) in `cortex.json`, record root cause in `error-traces.log`, and emit `[ESCALATION_GATE]`.
