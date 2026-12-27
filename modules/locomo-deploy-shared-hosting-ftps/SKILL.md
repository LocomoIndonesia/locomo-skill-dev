---
name: locomo-deploy-shared-hosting-ftps
description: Deterministic deployment playbook for shared hosting (cPanel/DirectAdmin/FTPS without Docker) with version parity, zero-secret hygiene, and smoke testing.
risk: safe
source: locomo_skill_dev
---

# Locomo Deploy: Shared Hosting (cPanel / FTPS)

## When to Use
- Deploying PHP/Laravel or static web builds to cPanel, DirectAdmin, or FTPS hosting without Docker
- Ensuring runtime parity (PHP/Node version) and asset cache busting after upload

## Do NOT Use
- Committing or pasting `.env` files, database passwords, or FTPS credentials into Git or chat
- Deploying to production without explicit human confirmation (`[DESTRUCTIVE_GATE]`)

## The Iron Law
```
Build locally, protect secrets (use locomo.keylocker AD-017 when available), upload atomically via encrypted FTPS, and verify HTTP 200 + critical flow after upload.
```

## Steps
1. Verify local vs server PHP/Node version parity.
2. Build production bundle locally (`npm run build`, `composer install --no-dev --optimize-autoloader`).
3. Upload changed artifacts via encrypted FTPS (`--ssl-reqd`).
4. Bust asset cache versions and clear framework caches.
5. Smoke test HTTP `200`, assets, and 1 critical user flow.
