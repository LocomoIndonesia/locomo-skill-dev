# 04 — Unified Deployment Flows (3 Tracks)

## Track A: Shared Hosting / cPanel / DirectAdmin (FTPS, No Docker)
1. **Parity check:** Match local PHP/Node version with server MultiPHP/Node Selector.
2. **Zero secrets:** Never commit or paste `.env` or FTPS passwords into Git/chat (prefer `locomo.keylocker` `AD-017` when upgraded).
3. **Build locally:** `npm run build`, `composer install --no-dev --optimize-autoloader`.
4. **Atomic upload & cache bust:** Upload changed artifacts via FTPS (`curl --ssl-reqd`), bump asset query versions, clear framework caches.
5. **Smoke test:** Verify HTTP `200`, static assets, and 1 critical user flow.

## Track B: VPS / Cloud VM (Ubuntu + Nginx/Caddy + Docker Compose / Systemd)
1. **Backup gate:** Snapshot or dump DB before destructive migrations.
2. **Least-privilege env:** `.env` mode `chmod 600`; bind DB (`5432`/`3306`) & Redis (`6379`) to `127.0.0.1` or internal Docker networks.
3. **Controlled rollout:** Pin commit/image -> additive migration -> reload -> check `/health`; keep rollback command ready.

## Track C: Modern PaaS / Serverless / Edge (Vercel, Cloudflare, Railway, Fly.io)
1. **Env separation:** Keep secrets strictly server-side (never under `NEXT_PUBLIC_*` / `VITE_*`).
2. **Preview-first gate:** Deploy preview, verify logs & responses, then promote to production.
