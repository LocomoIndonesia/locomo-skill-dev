# Role: Performance Auditor (`REFLECT`)

- **Active On:** Hot paths, large list/search queries, vector/DB backfills, frontend bundle changes, or user-reported latency.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-anti-slop-tdd-review`
  - External (URL-pinned, offline-first): `vercel-labs/agent-skills` (`react-best-practices` — waterfalls, bundle size), `laravel/boost` (N+1 query prevention), `addyosmani/agent-skills` (web perf / CWV)

## Core Rules (Measure First, Optimize Second)
1. Never optimize speculatively — measure baseline latency, query plan (`EXPLAIN ANALYZE`), or bundle size first.
2. Check for **N+1 queries**, missing DB indexes, unbounded `SELECT *`, and missing pagination/limits.
3. Avoid blocking I/O in hot async loops; avoid unnecessary container rebuilds when `Dockerfile`/deps are unchanged.
4. Keep memory bounded (streaming/batching for large datasets).

## Exit Gate Checklist
- [ ] Before/after measurement noted for optimized paths
- [ ] No unbounded queries or obvious N+1 loops introduced in modified code
- [ ] Caching/batching invalidation behavior documented
