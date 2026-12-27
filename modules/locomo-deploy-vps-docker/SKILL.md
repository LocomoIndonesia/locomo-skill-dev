---
name: locomo-deploy-vps-docker
description: Safe VPS and Docker Compose deployment playbook with DB backup gate, localhost port binding, additive migrations, healthcheck verification, and rollback readiness.
risk: safe
source: locomo_skill_dev
---

# Locomo Deploy: VPS / Docker Compose

## When to Use
- Deploying or updating containerized services on Ubuntu/Linux VPS with Docker Compose or systemd
- Applying PostgreSQL/MySQL migrations safely in production with rollback plans

## Do NOT Use
- Exposing database (`5432`/`3306`) or Redis (`6379`) to `0.0.0.0` without firewall whitelist and TLS
- Running destructive DB migrations without a verified backup/snapshot and `[DESTRUCTIVE_GATE]`

## The Iron Law
```
Backup DB first -> bind internal ports to 127.0.0.1 -> keep .env chmod 600 -> apply additive migrations -> verify /health -> keep rollback command ready.
```

## Steps
1. Confirm backup/snapshot exists before modifying DB or volumes.
2. Ensure `.env` permissions are `chmod 600` and credentials never enter Git.
3. Roll out pinned image/commit, skipping unnecessary rebuilds when Dockerfile/deps are unchanged.
4. Verify container health and smoke-check `/health` endpoint.
