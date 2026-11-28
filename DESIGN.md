---
name: "Igor Amaral Portfolio — Swiss Typography Proof Sheet"
description: "Tactile print-proof editorial portfolio system built on warm cotton stock, foundry carbon ink, crimson press registration marks, and compressed display typography."
world: "swiss-typography-proof-sheet"
colors:
  crimson-press: "#B8321A"
  crimson-crop: "#C93B22"
  vermilion-on-dark: "#F27457"
  cotton-paper: "#F3EFE6"
  bright-vellum: "#FAF7F0"
  soft-rule-cream: "#E5DFD2"
  warm-stone-rule: "#C6BEB0"
  foundry-carbon: "#111214"
  slate-carbon: "#3A3D44"
  graphite-meta: "#555962"
typography:
  display:
    fontFamily: "'Big Shoulders Display', sans-serif"
    fontSize: "clamp(3.9rem, 7.3vw, 6.5rem)"
    fontWeight: 800
    lineHeight: 0.86
    letterSpacing: "-0.015em"
  headline:
    fontFamily: "'Big Shoulders Display', sans-serif"
    fontSize: "clamp(2rem, 3.2vw, 2.8rem)"
    fontWeight: 800
    lineHeight: 0.96
    letterSpacing: "-0.01em"
  title:
    fontFamily: "'Big Shoulders Display', sans-serif"
    fontSize: "2.2rem"
    fontWeight: 800
    lineHeight: 0.96
    letterSpacing: "-0.01em"
  body:
    fontFamily: "'Archivo', sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: "0em"
  label:
    fontFamily: "'Space Mono', monospace"
    fontSize: "0.75rem"
    fontWeight: 700
    lineHeight: 1.4
    letterSpacing: "0.05em"
rounded:
  none: "0px"
spacing:
  space-1: "4px"
  space-2: "8px"
  space-3: "12px"
  space-4: "16px"
  space-5: "24px"
  space-6: "36px"
  space-7: "56px"
  space-8: "84px"
components:
  button-primary:
    backgroundColor: "{colors.foundry-carbon}"
    textColor: "{colors.cotton-paper}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "10px 18px"
  button-primary-hover:
    backgroundColor: "{colors.crimson-press}"
    textColor: "{colors.bright-vellum}"
  button-secondary:
    backgroundColor: "{colors.bright-vellum}"
    textColor: "{colors.foundry-carbon}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "10px 18px"
  button-secondary-hover:
    backgroundColor: "{colors.soft-rule-cream}"
  control-button:
    backgroundColor: "{colors.bright-vellum}"
    textColor: "{colors.foundry-carbon}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "6px 12px"
  control-button-hover:
    backgroundColor: "{colors.foundry-carbon}"
    textColor: "{colors.cotton-paper}"
  filter-chip:
    backgroundColor: "{colors.bright-vellum}"
    textColor: "{colors.foundry-carbon}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "7px 12px"
  filter-chip-active:
    backgroundColor: "{colors.foundry-carbon}"
    textColor: "{colors.cotton-paper}"
  proof-plate:
    backgroundColor: "{colors.bright-vellum}"
    textColor: "{colors.foundry-carbon}"
    rounded: "{rounded.none}"
    padding: "20px"
  proof-plate-inverted:
    backgroundColor: "{colors.foundry-carbon}"
    textColor: "{colors.cotton-paper}"
    rounded: "{rounded.none}"
    padding: "20px"
  wip-card:
    backgroundColor: "{colors.bright-vellum}"
    textColor: "{colors.foundry-carbon}"
    rounded: "{rounded.none}"
    padding: "24px"
  plate-stamp:
    backgroundColor: "{colors.foundry-carbon}"
    textColor: "{colors.cotton-paper}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "5px 11px"
  site-header:
    backgroundColor: "{colors.cotton-paper}"
    textColor: "{colors.foundry-carbon}"
    rounded: "{rounded.none}"
    height: "58px"
---

# Design System: Igor Amaral Portfolio

## Overview

**Creative North Star: "The Swiss Foundry Proof Sheet"**

This visual system treats a software engineering portfolio as a calibrated press proof printed on warm, unbleached cotton stock. High-contrast foundry carbon ink sits over a subtle 24px registration dot-grid, divided by 1px solid and dashed hairlines and anchored at the viewport perimeter by crimson crosshair crop marks. Every surface is strictly square-cut (`0px` border radius), allowing typography, crisp tabular metadata, and inverted carbon focal plates to carry visual authority without decorative blur or rounded-card softness.

The architecture pairs two authentic press modes: a default daylight cotton sheet (`:root`) and an inverted **Negative Proof** dark plate (`html.dark`), toggled persistently in the sticky header. Motion is purposefully mechanical—driven by GSAP (`ScrollTrigger` and `Flip`) with crisp `power2`/`power3` easing on page load, section rules, plate glyphs, and project filtering—and collapses immediately to zero motion under `prefers-reduced-motion: reduce`.

**Key Characteristics:**
- Tactile cotton-stock ground (`#F3EFE6`) with a 24px micro-dot matrix and crisp `1px` carbon framing (`#111214`).
- Three-voice typographic discipline: compressed uppercase `Big Shoulders Display` headlines, neutral `Archivo` prose, and tabular `Space Mono` technical specifications.
- Sharp `0px` geometry across every plate, stamp, button, avatar frame, and table row.
- Inverted carbon-on-paper focal plates (`.proof-plate.is-inverted` and `.readme-block`) that flip cleanly in Negative Proof (`html.dark`) mode.
- Calibrated GSAP registration choreography (`ScrollTrigger` scrub progress bar, rule line scale-in, staggered plate reveals, and `Flip` filter transitions).

## Colors

A restrained, press-calibrated palette of warm cotton neutrals and foundry carbon inks, punctuated by a single crimson registration family.

### Primary
- **Crimson Press** (`#B8321A`): Primary interactive accent (`--accent`) used for hover state fills on primary buttons and archive links, active navigation underlines, section index labels, and focus-visible rings.
- **Crimson Crop** (`#C93B22`): Press registration accent (`--accent-crop`) reserved for the 8 perimeter crosshair crop marks, specimen rule `+` dividers, and the 3px top scroll-progress bar.
- **Vermilion On-Dark** (`#F27457`): High-visibility accent (`--accent-on-dark`) used on dark inverted surfaces such as the `// sobre mim` carbon block in light mode, and promoted to `--accent-crop` in Negative Proof (`html.dark`).

### Neutral
- **Cotton Paper** (`#F3EFE6`): Primary page canvas (`--paper`), sticky header ground, footer ground, and inset surface for stack tags and focus callouts.
- **Bright Vellum** (`#FAF7F0`): Elevated card and proof-plate ground (`--paper-bright`), secondary button fill, and text color on crimson-hovered actions.
- **Soft Rule Cream** (`#E5DFD2`): Quiet hover wash (`--paper-wash`) for table rows, secondary buttons, filter chips, and WIP stamp badges.
- **Warm Stone Rule** (`#C6BEB0`): Soft internal divider (`--rule-soft`) used for horizontal table borders, dashed plate footers, and secondary metadata separators.
- **Foundry Carbon** (`#111214`): Primary ink (`--ink`) and strong structural rule (`--rule-strong`) used for display type, 1px plate borders, 2px header/footer rules, primary buttons, and inverted lead plates.
- **Slate Carbon** (`#3A3D44`): Secondary prose ink (`--ink-muted`) for taglines, project narrative paragraphs, and resting navigation links.
- **Graphite Meta** (`#555962`): Tertiary specification ink (`--ink-faint`) for tabular monospace indices, years, locations, and footer notes.

### Negative Proof (`html.dark`) Variant
When `html.dark` is active, the palette inverts onto a carbon-plate surface (`#111214` `--paper`, `#191B1F` `--paper-bright`, `#202329` `--paper-wash`) with cotton-cream ink (`#F3EFE6` `--ink`, `#C2C5CE` `--ink-muted`, `#969AA6` `--ink-faint`), warm bone rules (`#E6E1D6` `--rule-strong`, `#31353E` `--rule-soft`), and brightened coral-crimson registration accents (`#E85A3F` `--accent`, `#F27457` `--accent-crop`, `#B8321A` `--accent-on-dark`). Inverted plates (`.proof-plate.is-inverted`) flip to `#F3EFE6` paper with `#111214` ink to preserve focal contrast.

### Named Rules
**The Registration-Only Accent Rule.** Crimson (`#B8321A` / `#C93B22` in light mode; `#E85A3F` / `#F27457` in dark mode) is strictly rationed for press marks, active state transitions, focus rings, and key metadata labels—never for full-bleed backgrounds or decorative gradients.
**The Negative Proof Polarity Rule.** Every surface inverted in light mode (such as the `#01` lead proof plate and the `// sobre mim` block) must retain distinct foreground/background polarity when `html.dark` is toggled.

## Typography

**Display Font:** `Big Shoulders Display` (with `sans-serif` fallback; weights `700`, `800` self-hosted in WOFF2)
**Body Font:** `Archivo` (with `sans-serif` fallback; weights `400`, `500`, `600`, `700` self-hosted in WOFF2)
**Label/Mono Font:** `Space Mono` (with `monospace` fallback; weights `400`, `700` self-hosted in WOFF2)

**Character:** A high-tension Swiss print pairing where tightly tracked, compressed uppercase display headlines collide with clinical tabular monospace specs and open, readable grotesk body copy.

### Hierarchy
- **Display** (`800`, `clamp(3.9rem, 7.3vw, 6.5rem)`, `0.86` line-height, `-0.015em` tracking): Uppercase hero monument (`.hero-title`) and inner page headings (`clamp(3.4rem, 6.4vw, 5.6rem)`, `0.88` line-height on `.page-heading`).
- **Headline** (`800`, `clamp(2rem, 3.2vw, 2.8rem)`, `0.96` line-height, `-0.01em` tracking): Uppercase section titles (`.section-title`) paired with right-aligned folio codes.
- **Title** (`800`, `1.55rem`–`2.5rem`, `0.85`–`1.05` line-height): Plate indices (`2.5rem`), proof plate and project archive titles (`2.2rem`), WIP titles (`2rem`), experience/education headings (`1.65rem`–`1.7rem`), and tool group / now-strip headers (`1.55rem`).
- **Body** (`400`–`600`, `0.88rem`–`1.15rem`, `1.45`–`1.6` line-height): Neutral `Archivo` copy capped at `52ch`–`72ch` measure across hero bios, project taglines, narrative paragraphs, and timeline summaries.
- **Label** (`700` or `400`, `0.75rem`, `1.4` line-height, `0.015em`–`0.08em` tracking): Uppercase `Space Mono` navigation links, status stamps, filter buttons, stack tags, folio codes, and tabular numeric indices (`font-variant-numeric: tabular-nums`).

### Named Rules
**The Condensed-Uppercase Display Rule.** Display and section headings set in `Big Shoulders Display` use bold/extra-bold weight (`800`), tight negative tracking (`-0.01em` to `-0.015em`), and compressed leading (`0.86`–`0.96`) so headlines read like wood-type blocks.
**The Tabular Spec Sheet Rule.** All showcase indices (`01`–`04`), project years, period strings, and status stamps use `Space Mono` with `font-variant-numeric: tabular-nums` without artificial code prefixes.

## Layout

The page grid sits within a centered `1320px` container (`--container-max`) with fluid horizontal gutters (`clamp(20px, 3.2vw, 48px)`). An 8-step spacing scale (`4px`, `8px`, `12px`, `16px`, `24px`, `36px`, `56px`, `84px` mapped to `--space-1` through `--space-8`) governs internal card padding, vertical section cadence, and split-grid gaps.

- **Hero Split (`.hero-split`):** Asymmetric `1.15fr 1fr` grid pairing the left identity column (`IGOR AMARAL` + action buttons) against a `1px`-bordered right technical ledger (role specification, bio lead, and `78px` framed portrait), followed immediately above the fold by a 4-column proof plate grid (`.proof-plates-grid`).
- **Section Cadence (`.section-block`):** Every major band opens with a full-width `.specimen-rule` (two `1px` carbon lines joined by a crimson `+` cross), followed by `.section-head` and a bordered grid or table (`3-column` `.now-grid`, `2-column` `.wip-grid`, `5-column` `.project-table` rows).
- **Inner Page Splits:** `/projetos/` pairs a `minmax(220px, 0.75fr) 1.25fr` header split with `minmax(250px, 320px) minmax(0, 1fr)` two-column `.project-entry` sheets; `/sobre/` uses `1.05fr 1fr` for the `// sobre mim` + narrative grid, `230px 1fr` experience rows, `2-column` education/tools grids, and a `3-column` contact strip.
- **Responsive Breakpoints:**
  - `<= 1120px`: `.proof-plates-grid` collapses to 2 columns; `.hero-split` stacks vertically with a top rule on `.hero-ledger`; `.project-row` hides `.row-stack` and switches to 4 columns.
  - `<= 820px`: `.brand-sep` and `.brand-loc` hide; multi-column splits (`.now-grid`, `.wip-grid`, `.edu-grid`, `.tools-grid`, `.contact-links`, `.project-entry`, `.exp-item`, `.page-head-split`, `.about-hero-split`, `.about-overview-grid`) collapse to 1 column with horizontal dividers replacing vertical rules.
  - `<= 600px`: Perimeter crop marks trim from 8 to 4 corners (`10px` size); `.site-nav` wraps onto a full-width second header row; `.proof-plates-grid` compacts to a tight 2-column grid (`10px` gap, `175px` min-height); `.project-row` stacks to 1 column.

## Elevation & Depth

This system is **flat-by-default** and relies on `1px` and `2px` carbon structural rules (`--rule-strong`, `--rule-soft`) and background tonal shifts (`#F3EFE6` paper vs. `#FAF7F0` bright vellum vs. `#111214` inverted plate) to establish hierarchy. Shadows appear strictly on pointer hover over interactive proof plates, WIP cards, and contact cards.

### Shadow Vocabulary
- **Offset Hover Shadow** (`box-shadow: 4px 4px 12px rgba(17, 18, 20, 0.08)` in light mode; `4px 4px 14px rgba(0, 0, 0, 0.35)` in `html.dark` via `--shadow-offset`): Applied alongside a `-2px` to `-3px` vertical lift and crimson border shift (`--accent`) on `:hover` of `.proof-plate`, `.wip-card`, and `.contact-card`.

### Named Rules
**The Flat-By-Default Rule.** Resting surfaces carry zero `box-shadow`; structural separation comes from `1px` carbon borders, `1px` dashed internal rules, and tonal paper contrast (`#F3EFE6` vs. `#FAF7F0`).

## Shapes

Every element in the system enforces **strict `0px` corners** (`border-radius` is `0px` everywhere). Form language is defined by crisp rectangular plates, `1px solid var(--rule-strong)` perimeters, `2px solid var(--rule-strong)` sticky header and footer anchors, `1px dashed var(--rule-soft)` metadata dividers inside plates and project sheets, and custom `38px × 38px` single-stroke geometric SVG proof glyphs.

## Components

Components feel mechanical, press-stamped, and tactile—with crisp state inversions and zero soft pill shapes.

### Buttons
- **Shape:** Square-cut (`0px` radius), `1px solid` border, uppercase `Space Mono` (`0.78rem`, `700` weight, `0.07em` tracking).
- **Primary (`.btn-primary`):** Foundry Carbon fill (`#111214`) with Cotton Paper text (`#F3EFE6`), `10px 18px` padding, and inline arrow shift (`translateX(3px)` on hover).
- **Hover / Focus:** Primary transitions (`0.16s ease`) to Crimson Press fill (`#B8321A`) with Bright Vellum text (`#FAF7F0`); keyboard focus displays a `2px solid var(--accent)` outline with `3px` offset.
- **Secondary (`.btn-secondary`) & Header Controls (`.control-btn`):** Bright Vellum (`#FAF7F0`) fill with Foundry Carbon border and text. `.btn-secondary` shifts to `#E5DFD2` on hover; `.control-btn` (`6px 12px` padding) inverts to Foundry Carbon background with Cotton Paper text.

### Chips & Stamps
- **Filter Chips (`.filter-btn`):** `0px` radius, `1px solid var(--rule-strong)`, Bright Vellum (`#FAF7F0`) ground, `7px 12px` padding, `0.75rem` uppercase `Space Mono`. Active state inverts to Foundry Carbon (`#111214`) with Cotton Paper (`#F3EFE6`) text and triggers GSAP `Flip` grid choreography (`0.42s power2.inOut`).
- **Status Stamps (`.plate-stamp`) & Stack Tags (`.stack-item`):** `.plate-stamp` uses solid Foundry Carbon fill (`#111214`) with Cotton Paper text (`5px 11px` padding); inside `.proof-plate.is-inverted` it shifts to Crimson Press (`#B8321A`) with `#FAF7F0` text; `.is-wip-stamp` uses Soft Rule Cream (`#E5DFD2`) with `#111214` ink. `.stack-item` and `.tool-items li` use Cotton Paper (`#F3EFE6`) with `1px solid var(--rule-soft)`.

### Cards / Containers
- **Proof Plates (`.proof-plate`):** `0px` radius, `1px solid var(--rule-strong)`, Bright Vellum (`#FAF7F0`) ground, `20px` padding, `300px` desktop min-height (`175px` below `600px`). Lead plate (`01`) uses `.is-inverted` (Foundry Carbon `#111214` ground with `#F3EFE6` ink). Hover lifts `-3px`, applies `--shadow-offset`, shifts border to `--accent`, and rotates `.plate-glyph` `45deg` (`0.32s power2.out`).
- **WIP Cards (`.wip-card`), Project Entries (`.project-entry`), & Contact Cards (`.contact-card`):** `0px` radius, `1px solid var(--rule-strong)`, Bright Vellum (`#FAF7F0`) ground, `20px`–`28px` padding, internal `1px dashed` or `1px solid` `--rule-soft` dividers. `.wip-card` and `.contact-card` lift `-3px`/`-2px` with `--shadow-offset` and `--accent` border on hover.

### Navigation
- **Sticky Header (`.site-header`):** `58px` min-height, Cotton Paper (`#F3EFE6`) ground, `2px solid var(--rule-strong)` bottom border. Left brand (`Igor Amaral @igor-mrs`) pairs an `8px` crimson square mark with bold identity text; center `.site-nav` links (`0.78rem` uppercase `Space Mono`, `0.08em` tracking) mark active route with a `2px solid var(--accent)` bottom underline; right `.header-controls` group language (`PT`/`EN`) and theme (`Escuro`/`Dark` vs. `Claro`/`Light`) toggles.

### Press Registration Frame & Progress Bar
- **Viewport Crops (`.proof-frame-crops`) & Scroll Progress (`.scroll-progress`):** Eight fixed `14px × 14px` crimson (`#C93B22`) crosshair crop marks pinned around the viewport edge (`pointer-events: none`), paired with a `3px` top-edge crimson progress bar scrubbed via GSAP `ScrollTrigger` (`scaleX(0)` to `scaleX(1)`).

## Do's and Don'ts

### Do:
- **Do** keep all corners strictly square (`0px` radius) across cards, buttons, stamps, images, and tags.
- **Do** pair `Big Shoulders Display` (`800`) headlines with `Archivo` prose and `Space Mono` tabular metadata.
- **Do** enforce flat surfaces at rest, reserving `--shadow-offset` exclusively for interactive card hover states.
- **Do** guard all GSAP timelines, `ScrollTrigger` scrubs, `Flip` transitions, and CSS hover transitions behind `prefers-reduced-motion: reduce`.
- **Do** preserve clear polarity on inverted plates (`.proof-plate.is-inverted`, `.readme-block`) in both default Cotton Paper and Negative Proof (`html.dark`) modes.

### Don't:
- **Don't** introduce rounded corners (`border-radius > 0`), glassmorphism, or decorative multi-stop gradients.
- **Don't** use crimson (`#B8321A`, `#C93B22`) as a full-page background or exceed its registration/accent role.
- **Don't** replace `Space Mono` tabular codes or `1px` carbon structural rules with generic pill badges or borderless floating cards.
- **Don't** break the `52ch`–`72ch` prose reading measure or allow raw unstyled text to span the full `1320px` container.
