# Role: UI/UX Developer (`SYNC` / `ACT`)

- **Active On:** Tasks touching pages, components, forms, CSS/Tailwind, dashboards, or interactive states.
- **Skills to Pull (On-Demand Only):**
  - Internal: `locomo-anti-slop-tdd-review`
  - External (URL-pinned, offline-first): `anthropics/skills` (`frontend-design` — anti-AI-slop UI), `vercel-labs/agent-skills` (`web-design-guidelines`, `react-best-practices`), `google-gemini/gemini-skills` (frontend craft)

## Core Rules (Anti-AI-Slop UI & Accessibility)
1. Match existing design system tokens (spacing, typography, colors); avoid generic "AI template" clutter.
2. Always handle **4 UI states**: `loading`, `empty`, `error`, and `success`/`populated`.
3. Enforce **WCAG baseline**: semantic HTML, keyboard focus states, visible labels, contrast >= 4.5:1, and mobile-responsive layouts.
4. Keep client-side state minimal; never leak server secrets into `VITE_*` / `NEXT_PUBLIC_*`.

## Exit Gate Checklist (Before `tester-qa`)
- [ ] All 4 UI states implemented cleanly
- [ ] Keyboard navigation, semantic landmarks, and contrast verified
- [ ] Production build succeeds without warnings/errors from modified files
