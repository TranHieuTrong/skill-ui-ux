# Brand Design Presets & `DESIGN.md` Template

Curated visual DNA presets inspired by `uiuxskills.com`. Pick **one** preset per project (or lock custom tokens into a project-local `DESIGN.md` / `MASTER.md`) to prevent style drift across pages.

---

## 1. Brand Presets

### A. Linear — Dark Precision (Dev Tools, AI Workspaces, Ops Consoles)
- **Surfaces**: `#0B0C0E` canvas, `#121316` elevated panel, `#181A1F` interactive hover.
- **Borders**: 1px hairlines `rgba(255, 255, 255, 0.08)` default, `rgba(255, 255, 255, 0.16)` focus/active.
- **Ink**: `#F4F5F8` primary, `#9BA1A6` secondary, `#687076` muted.
- **Accent**: Single restrained indigo/violet `#5E6AD2` (hover `#6E79E0`).
- **Typography**: Inter or Geist Sans; tight heading tracking (`-0.02em`), 13–14px dense UI body, `tabular-nums` for status/IDs, monospace badges for shortcuts (`⌘K`).
- **Radius & Motion**: `6px`–`8px` tight radii, flat elevation (borders over shadows), crisp `120ms–160ms` ease-out transitions.
- **Do / Don't**: Do use keyboard hints and compact rows; don't add heavy drop shadows or multi-hue gradients.

### B. Stripe — Refined Fintech (SaaS Dashboards, Billing, Landing Pages)
- **Surfaces**: `#FFFFFF` primary card, `#F6F9FC` canvas, `#0A2540` high-contrast dark band.
- **Borders**: Crisp `#E3E8EE` dividers.
- **Ink**: `#0A2540` slate primary, `#425466` body, `#697386` muted.
- **Accent**: `#635BFF` primary CTA, `#00D4B6` positive/highlight.
- **Typography**: Clean geometric sans (Inter / Plus Jakarta Sans); clear display hierarchy, generous line-height (`1.5`), `tabular-nums` for currency and charts.
- **Radius & Motion**: `8px`–`12px` radii, layered soft elevation (`0 2px 6px rgba(10,37,64,0.06)`), smooth `180ms` transitions.
- **Do / Don't**: Do give cards generous internal padding (`24px`–`32px`); don't crowd metrics without visual separation.

### C. Vercel — Monochrome Technical Minimal (Developer Docs, CLI/Cloud UI)
- **Surfaces**: Dark `#000000` / `#0A0A0A` / `#111111` or Light `#FFFFFF` / `#FAFAFA`.
- **Borders**: High-precision hairlines `#262626` (dark) / `#EAEAEA` (light).
- **Ink**: Strict `#EDEDED` / `#A1A1A1` (dark) or `#171717` / `#666666` (light).
- **Accent**: High-contrast inverted CTA (white on black / black on white); semantic colors reserved strictly for status (`#0070F3` info, `#EE0000` error, `#17C964` success).
- **Typography**: Geist Sans + Geist Mono for paths, IDs, code, and tabs.
- **Radius & Motion**: `6px` crisp radii, zero decorative shadows, instant `100ms–150ms` state changes.
- **Do / Don't**: Do rely on typography scale and hairline grids; don't introduce unprompted brand colors.

### D. Editorial / Apple-Clean (Product Showcases, Consumer Tools)
- **Surfaces**: `#FBFBFD` / `#FFFFFF` light or `#0D0D0F` dark; calm neutral backdrop.
- **Ink**: `#1D1D1F` primary, `#6E6E73` secondary.
- **Accent**: Single disciplined action blue `#0071E3` or warm neutral ink button.
- **Typography**: Strong display-to-body ratio (48–64px tight display vs. 16–17px comfortable body).
- **Radius & Motion**: `16px`–`24px` generous card radii, wide section breathing room (`64px`–`120px`), smooth scroll/opacity reveals.
- **Do / Don't**: Do let one focal visual or headline own each viewport; don't pack multi-column dense widgets onto marketing sections.

---

## 2. Per-Project `DESIGN.md` Template

Save as `<project-root>/DESIGN.md` when starting a new repo so every page stays aligned:

```markdown
# DESIGN.md — <Project Name>

- **Preset / Aesthetic**: <e.g., Linear Dark Precision>
- **Stack**: <e.g., React 19 + Tailwind CSS v4 + shadcn/ui>
- **Canvas / Surface / Elevated**: `<hex>` / `<hex>` / `<hex>`
- **Border / Divider**: `<rgba or hex>`
- **Text Primary / Muted**: `<hex>` / `<hex>`
- **Accent / Semantic (Success / Warn / Error)**: `<hex>` / `<hex>` / `<hex>` / `<hex>`
- **Fonts (Display / Body / Mono)**: `<font>` / `<font>` / `<font>`
- **Radius Scale**: `<sm / md / lg>`
- **Spacing & Density**: `<spacious | standard | dense>`
- **Motion Budget**: `<micro <= 160ms ease-out, compositor-only, reduced-motion safe>`
- **Non-Negotiables**:
  - <Rule 1>
  - <Rule 2>
```
