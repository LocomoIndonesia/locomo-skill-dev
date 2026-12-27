<!-- locomo-agent-os:bootstrap:start -->
# Locomo Agent OS Auto-Boot Rules (v12.5 — Portable Thin Index)

1. **Boot First:** Read `.locomo` -> probe `GET http://127.0.0.1:8000/memory/cortex?project_code=<project_code>` -> fallback `[DRIVERLESS MODE]` read `~/.locomo.agent/docs/<project_code>/` (`id.json`, `cortex.json`, `changelog.md`, `error-traces.log`) -> sandbox fallback `.docs/.locomo/`.
2. **Boot Report:** Emit concise `[OS_MODE: COGNITIVE v12.5]`, `Active Project`, `Current Phase`, `Last Work Done`, and `Active Task / Error Context`.
3. **Task-Value Gating:** Classify as `VIBE`, `FACTORY`, or `ARCHITECTURAL` before editing.
4. **Guardrails:** Relational first, skinny controller/fat service, max 3 repair retries (Circuit Breaker), `[DESTRUCTIVE_GATE]` before DROP/TRUNCATE/prod deploy, zero plaintext secrets (`AD-017`).
5. **Handover:** Update `cortex.json` & append `changelog.md` (with `X-Agent-Name` if using Gateway `:8000`).
<!-- locomo-agent-os:bootstrap:end -->
