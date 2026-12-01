# Accessibility, Motion Performance & Metadata Audits

Distilled playbooks from `fixing-accessibility`, `fixing-motion-performance`, and `fixing-metadata`. Load only the section matching the active audit or bug.

---

## 1. Accessibility (`fixing-accessibility`)

### High-Impact Checks
- **Semantic elements**: Use `<button type="button">` for actions, `<a href>` for navigation, `<header>/<main>/<nav>/<section>` for landmarks. Never attach `onClick` to a bare `<div>` or `<span>` as a substitute for a button.
- **Accessible names**: Every icon-only button, close button, and toggle must have `aria-label` (or visually hidden `sr-only` text). Decorative icons must carry `aria-hidden="true"`.
- **Keyboard & Focus**:
  - All interactive elements must be reachable via `Tab` and activatable via `Enter`/`Space` with a visible `:focus-visible` ring.
  - Modals, drawers, and popovers must trap focus while open, close on `Escape`, and restore focus to the trigger on close.
- **Dynamic updates**: Streamed AI responses, toast notifications, and async status updates need `aria-live="polite"` (or `"assertive"` only for critical errors).
- **Forms**: Associate `<label htmlFor>` with every input, link validation messages via `aria-describedby` + `aria-invalid="true"`, and focus the first invalid field or an error summary on submit failure.
- **Contrast**: Maintain WCAG AA (`>= 4.5:1` for normal text, `>= 3:1` for large text, icons, and borders/focus rings).

### Output Rule
Make surgical edits to existing markup; do not rewrite the component tree unless structure blocks keyboard/screen-reader semantics.

---

## 2. Motion Performance (`fixing-motion-performance`)

### Core Constraints
- **Compositor-only properties**: Animate **only** `transform`, `opacity`, and (sparingly) `clip-path`.
- **Banned animated properties**: Never animate layout or paint-heavy properties (`width`, `height`, `top`, `left`, `right`, `bottom`, `margin`, `padding`, `border-width`, `font-size`, or large `box-shadow`/`filter: blur()`).
  - For collapse/expand, animate `transform: scaleY` + `opacity` or CSS grid-template-rows transition only when measured smooth; prefer `clip-path` / `transform` overlays where possible.
- **Layer & `will-change` hygiene**: Apply `will-change: transform, opacity` only right before an active animation and remove it afterward—never leave `will-change` permanently on dozens of list items.
- **No layout thrashing**: Never interleave DOM reads (`getBoundingClientRect`, `offsetHeight`, `scrollTop`) and DOM writes inside loops or `scroll`/`resize` listeners. Batch reads before writes, or use CSS `animation-timeline: scroll()` / `IntersectionObserver` / `requestAnimationFrame`.
- **Reduced motion**: Wrap transitions/keyframes with `@media (prefers-reduced-motion: reduce)` or Motion's `useReducedMotion()`, collapsing spatial travel to instant or subtle opacity fades.
- **Stack discipline**: Fix animations inside the project's existing CSS / `motion/react` / GSAP setup—never force a library migration unless asked.

---

## 3. Metadata & SEO (`fixing-metadata`)

### Document & Route Checks
- **Title & description**: Every public route has a unique, concise `<title>` (~50-60 chars) and `<meta name="description">` (~120-160 chars).
- **Canonical URL**: Set `<link rel="canonical" href="...">` to prevent duplicate-route indexing.
- **Open Graph**: Include `og:title`, `og:description`, `og:type`, `og:url`, and `og:image` (absolute URL, 1200x630 recommended, with `og:image:alt`).
- **Twitter / X Card**: Include `twitter:card` (`summary_large_image`), `twitter:title`, `twitter:description`, and `twitter:image`.
- **Icons & manifest**: Verify `favicon.ico` / SVG icon, `apple-touch-icon`, and `manifest.webmanifest` links resolve without 404s.
- **Crawling**: Check `<meta name="robots">` / `robots.txt` / `sitemap.xml` so private/app routes are `noindex` and marketing pages are indexable.
- **Structured data**: Add valid JSON-LD (`Organization`, `SoftwareApplication`, `Article`, or `FAQPage`) on key landing/content routes matching visible page copy.

---

## Audit Output Format

For each verified issue:
- **Violation**: `<file>:<line>` — quoted snippet.
- **Why it matters**: One sentence on user/runtime impact.
- **Concrete fix**: Direct drop-in replacement.
