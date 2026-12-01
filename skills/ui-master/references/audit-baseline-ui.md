# Baseline UI & Visual Improvement Checklist

Distilled engineering guardrails from `baseline-ui` and `improve-ui`. Use when writing new Tailwind/React UI or polishing existing screens without breaking product identity.

## 1. Baseline UI Rules

### Stack & Primitives
- **Tokens**: Prefer Tailwind scale defaults and project CSS variables; use a `cn()` helper (`clsx` + `tailwind-merge`) for conditional classes.
- **Primitives**: Use accessible headless primitives (`Base UI`, `React Aria`, or `Radix UI`) for dialogs, popovers, menus, tabs, and selects. Never mix multiple primitive libraries on the same surface.
- **Icons & SVG**: Keep consistent stroke width and sizing (`size-4` / `size-5` aligned to text); never mix incompatible icon styles on one screen.

### Layout & Viewport
- **Dynamic viewport**: Use `h-dvh` / `min-h-dvh` instead of `h-screen` so mobile browser chrome does not clip content.
- **Safe areas**: Account for `env(safe-area-inset-*)` on sticky bars, bottom navs, and full-bleed mobile sheets.
- **Containment**: Set `min-w-0` and `truncate`/`break-words` inside flex/grid children so long strings or badges do not blow out container width.
- **Z-index discipline**: Use a small, explicit layer scale (base < sticky < dropdown/popover < modal/drawer < toast) rather than arbitrary `z-[9999]`.

### Typography & Content
- **Headings**: Apply `text-balance` to prevent awkward single-word orphans.
- **Paragraphs**: Apply `text-pretty` for natural line wrapping.
- **Numeric alignment**: Apply `tabular-nums` to metrics, timestamps, prices, counts, and table columns so numbers do not jitter when updating.
- **Input ergonomics**: Never disable paste (`onPaste` preventDefault), keep clear labels and helper/error text visible, and preserve user-entered values on validation failure.

### Interaction & Loading States
- **Micro-interactions**: Keep hover/press/toggle transitions `<= 200ms` using ease-out (`cubic-bezier(0.16, 1, 0.3, 1)` or Tailwind `ease-out`).
- **Async feedback**: Render layout-matched skeletons or inline pending states rather than blank screens or layout-jumping spinners; disable duplicate submits during flight.
- **Empty & error states**: Every list, table, or async view needs explicit empty and recoverable error states.

### Anti-Slop Rules
- Avoid gratuitous rainbow/neon gradients, stacked drop shadows, and glassmorphism on every card.
- Keep border radius nested consistently (`outerRadius = innerRadius + padding`, or a strict 2-3 token radius scale).
- Limit surface nesting; prefer hairline borders or subtle tonal shifts over heavy box borders around every sub-block.
- Maintain clear visual hierarchy: one primary action per section/card; demote secondary actions to ghost/outline.

## 2. Improve-UI Audit Workflow

When asked to review or upgrade an existing screen:
1. Inspect the component code and surrounding layout tokens first.
2. Preserve brand colors, layout structure, and product voice unless the user asks for a redesign.
3. Report only verified issues observed in code, formatted strictly as:
   - **Violation**: `<file>:<line>` + exact snippet.
   - **Why it matters**: One sentence describing the visual, usability, or layout bug.
   - **Concrete fix**: Minimal drop-in code replacement.
4. Apply fixes surgically if requested without rewriting unrelated modules.
