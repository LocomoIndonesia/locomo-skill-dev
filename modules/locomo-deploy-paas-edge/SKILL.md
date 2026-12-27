---
name: locomo-deploy-paas-edge
description: Preview-first deployment playbook for modern PaaS, serverless, and edge platforms (Vercel, Cloudflare Workers, Railway, Fly.io) with strict env separation.
risk: safe
source: locomo_skill_dev
---

# Locomo Deploy: PaaS / Serverless / Edge

## When to Use
- Deploying web apps, APIs, or edge functions to Vercel, Cloudflare Workers/Pages, Railway, or Fly.io
- Separating build-time public variables from runtime server secrets

## Do NOT Use
- Placing server secrets or API keys under client-exposed prefixes (`NEXT_PUBLIC_*`, `VITE_*`, `PUBLIC_*`)
- Promoting straight to production without verifying a Preview URL first (`[DESTRUCTIVE_GATE]`)

## The Iron Law
```
Separate public build-time vars from server runtime secrets. Deploy Preview -> verify logs & critical flow -> promote to Production only after human confirmation.
```

## Steps
1. Audit env vars: confirm zero secrets use client-exposed prefixes.
2. Deploy to Preview environment / branch URL first.
3. Verify HTTP `200`, runtime logs, and 1 critical end-to-end flow.
4. Promote to Production only after `[DESTRUCTIVE_GATE]` approval.
