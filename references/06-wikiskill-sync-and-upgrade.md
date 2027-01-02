# 06 — WikiSkill Sync, Upgrade to `locomo.agent` v12.5 & `locomo.id`

## 1. Compatibility Contract (`locomo-agent-os` `v12.5`+)
- Every `SKILL.md` (root and `modules/*/SKILL.md`) uses a **single-line YAML `description:`** (no `>-` or `|`).
- Required canonical sections: `## When to Use`, `## Do NOT Use`, `## The Iron Law` (fenced block).
- `skills/service.py` is **fail-explicit (`AD-015`)**: embeds into `wiki_skill_embeddings.embedding_v2` (`VECTOR(1024)`, `qwen3-embedding:0.6b`) with zero fake 1536-dim placeholder vectors.
- **Proactive Smart Brain (`domains/skills/brain.py`):** Fuses skill embeddings (threshold `0.38`), Laplace-smoothed reliability (`success_count`/`failure_count`), project-affinity boost (`+0.08`), `is_active` soft-toggle, and `skill_lifecycle_advice` (create/update/reuse).
- **Single-Active-Agent Capability Probe:** `POST /agents/capabilities/sync` & `GET /agents/capabilities/{agent_name}` probe only the currently active agent (`augment_native` guard) to avoid duplicating native agent skills.
- **Host-Side Graphify Scan & DocSections:** `locomo scan` / `POST /graph/{project_code}/ingest-symbols` extracts AST symbols and `.docs/**/*.md` heading chunks into Apache AGE (`locomo_kg`).
- **5-Layer OS Contract (`L0`–`L4`) & Zero-SQL Routers:**
  - `L0` User Space & Harness (`locomo-ui-presenter`, `locomo-lapc-plugins`)
  - `L1` Edge & Egress Proxy (`locomo-gateway-proxy`)
  - `L2` Kernel Core (`kernel/policy/`, `kernel/ontology/`, `kernel/packs/` — **no new layers**)
  - `L3` Internal OS Services (`domains/*`, all `domains/*/router.py` strictly `0 cur.execute`)
  - `L4` Resource & Drivers (`locomo-pg-age:pg15`, Ollama, Redis, optional external modules `locomo-graphify-ast`, `locomo-db-inspector`, `locomo-search-crawl`, `locomo-verify` via `AD-018`)
- **DEV vs LIVE Separation:** DEV (`http://127.0.0.1:8100`) and LIVE (`http://127.0.0.1:8000`) use separate tokens and databases (`locomo_memory_dev` vs `locomo_memory`). Never send a LIVE token to DEV `:8100` or vice versa.

## 2. Syncing into Full `locomo.agent`
1. Copy/link `locomo-skill-dev` and `modules/*` into `~/.locomo.agent/skills/library/`.
2. Call `/skills/ingest` against the target environment (`:8100` for DEV, `:8000` for LIVE) with its matching Bearer token:
   ```bash
   curl -X POST http://127.0.0.1:8100/skills/ingest \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer <DEV_TOKEN>" \
     -H "X-Agent-Name: locomo-skill-dev" \
     -d '{"library_path":"/root/.locomo.agent/skills/library","force_reindex":false}'
   ```
3. Record real outcomes via `POST /skills/{slug}/rate` so reliability ranking improves over time.

## 3. Optional Online Sync (`locomo.id/mcp` — Offline-First)
- Streamable HTTP MCP: `https://locomo.id/mcp` (optional, online-only; never blocks offline local work).
- OpenAPI 3.1.0: `https://locomo.id/docs/api.json`.
- On Full `locomo.agent`, store credentials using `locomo.keylocker` (`AD-017`, `lkl://...`) or `auth_mode: header_env_ref`.
