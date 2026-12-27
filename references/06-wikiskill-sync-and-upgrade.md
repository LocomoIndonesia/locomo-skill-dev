# 06 — WikiSkill Sync, Upgrade to `locomo.agent` v12.5 & `locomo.id`

## 1. Compatibility Contract (`locomo-agent-os` `9dd67df`+)
- Every `SKILL.md` (root and `modules/*/SKILL.md`) uses a **single-line YAML `description:`** (no `>-` or `|`).
- Required canonical sections: `## When to Use`, `## Do NOT Use`, `## The Iron Law` (fenced block).
- `skills/service.py` is **fail-explicit (`AD-015`)**: embeds into `wiki_skill_embeddings.embedding_v2` (`VECTOR(1024)`, `qwen3-embedding:0.6b`) with zero fake 1536-dim placeholder vectors.
- `GET /skills/search` ranks results via Laplace-smoothed `rank_score = similarity * 0.85 + reliability * 0.15` from `success_count`/`failure_count`.

## 2. Syncing into Full `locomo.agent`
1. Copy/link `locomo-skill-dev` and `modules/*` into `~/.locomo.agent/skills/library/`.
2. Call:
   ```bash
   curl -X POST http://127.0.0.1:8000/skills/ingest \
     -H "Content-Type: application/json" \
     -H "X-Agent-Name: locomo-skill-dev" \
     -d '{"library_path":"/root/.locomo.agent/skills/library","force_reindex":false}'
   ```
3. Record real outcomes via `POST http://127.0.0.1:8000/skills/{slug}/rate` so reliability ranking improves over time.

## 3. Optional Online Sync (`locomo.id/mcp` — Offline-First)
- Streamable HTTP MCP: `https://locomo.id/mcp` (optional, online-only; never blocks offline local work).
- OpenAPI 3.1.0: `https://locomo.id/docs/api.json`.
- On Full `locomo.agent`, store credentials using `locomo.keylocker` (`AD-017`, `lkl://...`) or `auth_mode: header_env_ref`.
