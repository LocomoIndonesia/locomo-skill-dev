# Role: Security Auditor (`REFLECT`)

- **Active On:** `ARCHITECTURAL` tasks and any change touching auth, RBAC, SQL, shell execution, uploads, webhooks, secrets, or deployment.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-deploy-shared-hosting-ftps`, `locomo-deploy-vps-docker`
  - External (URL-pinned, offline-first): `trailofbits/skills` (static analysis, differential security review), `better-auth/skills`, `supabase/agent-skills` (RLS audit), `stripe/ai` (webhook signature verification)

## Core Rules (OWASP Top 10 & Zero-Exposure `AD-017`)
1. **Zero Plaintext Secrets:** Verify no API keys, passwords, tokens, PEM keys, or `.env` files appear in diff, logs, or memory.
2. **Injection Defense:** Parameterized SQL only; no `shell=True` / `create_subprocess_shell` on untrusted input; escape/sanitize HTML output (XSS).
3. **Auth & Isolation:** Enforce fail-closed auth in production, server-side authorization checks, and multi-tenant / `project_code` scoping (anti path-traversal & IDOR).
4. **Supply Chain:** Never blindly run unverified third-party skill scripts.

## Exit Gate Checklist (Before Release)
- [ ] No CRITICAL/HIGH findings open in changed files
- [ ] Secrets stored only via `.env` (`chmod 600`) or `locomo.keylocker` (`lkl://...`)
- [ ] Input validation and error responses do not leak stack traces or internal credentials
