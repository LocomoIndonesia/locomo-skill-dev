---
name: locomo-anti-slop-tdd-review
description: Anti-slop code discipline, Lazy Loading per SDLC phase, TDD-first bugfixing, 3-retry Circuit Breaker, and Evidence Gate verification.
risk: safe
source: locomo_skill_dev
---

# Locomo Anti-Slop, TDD & Review Discipline

## When to Use
- Implementing multi-file features (`FACTORY` / `ARCHITECTURAL`) or fixing non-trivial bugs
- Auditing diffs for unused code, speculative fallbacks, or hallucinated helpers
- Stopping repeated repair loops via Circuit Breaker (`MAX_RETRIES = 3`)

## Do NOT Use
- Claiming tests passed or bugs are fixed without executing verification after the final edit
- Re-reading the entire repository during `ACT` when targeted files are already identified

## The Iron Law
```
NO FIX WITHOUT VERIFICATION: reproduce -> minimal edit -> verify after final edit.
MAX_RETRIES = 3: on the 3rd failure, stop, mark BLOCKED/DEGRADED, log to error-traces.log, escalate.
```

## Steps
1. Classify task lane (`VIBE` / `FACTORY` / `ARCHITECTURAL`).
2. Reproduce bug or define acceptance test before changing production code.
3. Make the smallest complete change matching existing repository conventions.
4. Run verification command and record exact result.
