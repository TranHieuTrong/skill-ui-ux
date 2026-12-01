---
name: ui-master
description: "Unified UI/UX design & frontend engineering skill combining ui-ux-pro-max (design systems, palettes, typography, stacks), knowns-ui (React 19 + Tailwind v4 AI product components), ui-skills (baseline-ui, accessibility, motion performance, SEO metadata audits), and brand design presets (Linear, Stripe, Vercel, Editorial). Use for building, upgrading, or auditing web/mobile/desktop UI."
---

# UI Master

Consolidated entrypoint across design intelligence, AI component kits, frontend audits, and brand presets.

## Token-Efficiency Rule (Progressive Disclosure)

Load **only** the sub-skill or reference file needed for the active request. Never read all references upfront.

## Routing Table

| Intent | Load / Use |
|---|---|
| New app/page design system, palettes, fonts, UX rules, stack best practices | Read `~/.gemini/config/skills/ui-ux-pro-max/SKILL.md`. Query `python ~/.gemini/config/skills/ui-ux-pro-max/scripts/search.py` when terminal execution is allowed; otherwise use its Quick Reference or [brand-presets.md](./references/brand-presets.md). Supports `--design-system`, `--persist` (`MASTER.md`), and dials `--variance`, `--motion`, `--density` (1-10). |
| Brand-aligned visual DNA (Linear, Stripe, Vercel, Editorial) or project `DESIGN.md` | Read [brand-presets.md](./references/brand-presets.md). |
| AI product UI in React 19 + Tailwind v4 (chat, agent graph, tool-call cards, approval cards, settings/app-shell blocks) | Read `~/.gemini/config/skills/knowns-ui/SKILL.md` and `~/.gemini/config/skills/knowns-ui/references/components.md` (`npx knowns-ui@latest init -y`, `view <name>`, `add <names...> -y`). Never edit installed files under `components/ui/knowns/` unless asked. |
| Baseline Tailwind rules, visual polish, or upgrading an existing screen | Read [audit-baseline-ui.md](./references/audit-baseline-ui.md). |
| Accessibility (ARIA/keyboard/focus), motion performance (jank/layout thrashing), or SEO/metadata | Read [audit-a11y-motion-seo.md](./references/audit-a11y-motion-seo.md). |

## Standard Workflows

### Build Flow
1. **Scope**: Identify product type, visual style or brand preset, tech stack, and platform (web vs. native).
2. **Lock Design System**: Generate/read `MASTER.md` (via `ui-ux-pro-max`) or `DESIGN.md` (via `brand-presets.md`) so colors, typography, spacing, and radii stay consistent across pages.
3. **Compose**: Build screens using existing project patterns, or install `knowns-ui` blocks/components when building a React 19 + Tailwind v4 AI product.
4. **Harden**: Pass output through the Always-On Guardrails (and `audit-baseline-ui.md` if needed) before finishing.

### Audit Flow
Inspect only the target file(s) against the matching reference checklist and output structured findings:
- **Violation**: Exact file line or code snippet.
- **Why it matters**: One concise sentence explaining the UX, performance, a11y, or SEO impact.
- **Concrete fix**: Minimal drop-in patch within the project's existing stack.

## Always-On Guardrails

- **Viewport & overflow**: Use `h-dvh`/`min-h-dvh` over `h-screen`, respect safe-area insets on mobile, and prevent unintended horizontal overflow.
- **Typography**: Apply `text-balance` on headings, `text-pretty` on body copy, and `tabular-nums` on counters, prices, and tables. Never block text pasting.
- **Motion**: Animate compositor-only properties (`transform`, `opacity`, `clip-path`), keep micro-interactions `<= 200ms` with ease-out curves, and honor `prefers-reduced-motion`.
- **Accessibility**: Use semantic HTML (`<button>`, `<a>`, `<label>`), require `aria-label` on icon-only controls, manage focus traps/restoration in overlays, and meet WCAG AA contrast.
- **Tokens**: Use theme/CSS variables (`--*`, shadcn tokens) instead of hard-coded hex values scattered across components.
- **Execution hygiene**: Follow workspace/user terminal rules—never run shell commands without permission; provide exact commands when blocked.
