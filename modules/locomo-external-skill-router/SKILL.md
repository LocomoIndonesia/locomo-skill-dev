---
name: locomo-external-skill-router
description: Offline-first router to curated official external coding skill repositories (pstack, obra/superpowers, addyosmani, vercel, laravel, supabase, trailofbits) without blind script execution.
risk: safe
source: locomo_skill_dev
---

# Locomo External Skill Router

## When to Use
- Looking up official framework/vendor best-practice skills (React/Next.js, Laravel, Supabase, Cloudflare, Stripe, Gemini, Trail of Bits)
- Routing to engineering methodology libraries (`pstack`, `obra/superpowers`, `addyosmani/agent-skills`, `gstack`)

## Do NOT Use
- Downloading or executing unverified third-party skill scripts without official publisher pinning and HITL approval
- Blocking local work when `https://locomo.id/mcp` or GitHub is offline

## The Iron Law
```
Reference verified official URLs only (zero blind script execution). Always serve local references/05-skill-library-index.md first (offline-first).
```

## Steps
1. Match user task to the appropriate tier in `references/05-skill-library-index.md`.
2. Return the exact official URL and purpose (no unverified mirrors).
3. Require explicit human approval before installing any external skill package.
