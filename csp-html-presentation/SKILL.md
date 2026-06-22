---
name: csp-html-presentation
description: Use when creating or revising standalone HTML slide decks for scientific, academic, or CSP-style talks, especially fixed 16:9 browser/PDF presentations using cspplot colors, Lato typography, embedded figures, tables, equations, or code.
---

# CSP HTML Presentation

Build fixed-size standalone HTML slides for academic talks in the CSP lab style.

## Core Principle

Create slide decks, not responsive websites. Follow the CSP LaTeX Beamer theme: fixed 16:9 slides, white canvas, Lato typography, Independence text, Glaucous frame accents, lower-left frame numbers, geometric section slides, embedded figures for portability, and print-safe CSS for PDF export.

## Bundled Files

- `template-csp-presentation.html`: start here for a new deck or when replacing a weak existing deck.
- `template-csp-presentation.pdf`: generated review PDF for the template.
- `examples/example-advanced.html`: read only when you need concrete component examples for figures, stat cards, tables, equations, code, or comparison layouts.
- `examples/example-advanced.pdf`: generated review PDF for the component examples.
- `examples/example-how-to-use-skill.html`: read when you need a worked example deck that explains how to apply this skill.
- `examples/example-how-to-use-skill.pdf`: generated review PDF for the worked example deck.
- `scripts/refresh-pdfs.sh`: run after creating or editing HTML decks; it refreshes sibling PDFs for review.

## Workflow

1. Identify talk title, venue, duration, audience, required figures/tables, and whether the output must be a single self-contained HTML file.
2. Start from `template-csp-presentation.html` unless the user provides an existing deck.
3. Keep every slide as `<section class="slide">` with a fixed 1280x720 canvas. Split content instead of allowing scroll.
4. Use CSP variables exactly unless the user explicitly asks for a different identity.
5. Embed final local images as base64 data URIs when the deck must travel as one file.
6. Refresh the sibling PDF immediately after every HTML creation or edit:
   `bash csp-html-presentation/scripts/refresh-pdfs.sh path/to/deck.html`
7. Verify the HTML in a browser and the refreshed PDF before delivery.

## CSP Style

The HTML template should roughly follow `beamerthemecsplab.sty` from `CogSciPrag/CSP-styles-and-templates/latex`.

| Token | Hex | Use |
| --- | --- | --- |
| `--csp-text` | `#575463` | Body text, titles, headings |
| `--csp-blue` | `#6082B6` | Frame-title bar, subtitles, bullets, frame numbers |
| `--csp-red` | `#BF4F51` | Strong emphasis |
| `--csp-yellow` | `#E6BE8A` | Highlight accents |
| `--csp-opal` | `#A8C3BC` | Secondary accents |
| `--csp-green` | `#4F7942` | Footer citations, positive accents |
| `--csp-soft-blue` | `#E7ECF4` | Section-slide octagon fill |

Typography: Lato, matching the LaTeX theme. Use bold large frame titles, normal-weight blue subtitles, and compact list spacing. If Lato cannot load offline, fall back to system sans-serif.

Visual structure:

- Title slide is white, not dark: large text title in `--csp-text`, author in `--csp-blue`, optional date near the lower-left.
- Content slides have a short vertical `--csp-blue` bar at the top-left beside the frame title.
- Section slides use the old Beamer motif: a diagonal blue line, pale blue octagon centered on the slide midpoint, and section title anchored near the page center.
- Footline frame numbers sit at the lower-left in `--csp-blue`; footnote citations sit lower-right in `--csp-green`.
- Itemize bullets are blue triangular markers for top-level bullets and small blue dots for nested bullets.

## Slide Patterns

Use these structural classes from the template:

```html
<section class="slide title-slide">...</section>
<section class="slide section-slide"><div class="octagon"></div>...</section>
<section class="slide">...</section>
<div class="two-col"><div class="col-wide">...</div><div class="col-narrow">...</div></div>
<div class="figure-container"><img src="data:image/png;base64,..."></div>
<span class="tag gold">planned</span>
<div class="highlight">Key interpretation</div>
<div class="highlight warning">Check this assumption</div>
<div class="highlight success">Validated result</div>
<span class="slide-num">4</span>
<div class="footcite">(Author, 2026)</div>
```

## Boxes and Color Controls

Use CSS variables as semantic controls. Change component classes first; add inline hex colors only for external plots or imported assets.

| Need | Class or token | Use |
| --- | --- | --- |
| Main interpretation box | `.highlight` with `--csp-blue` | Default explanatory callout |
| Check or warning box | `.highlight.warning` with `--csp-red` | Model checks, exclusions, failure states |
| Validated result box | `.highlight.success` with `--csp-green` | Robustness checks, accepted outputs |
| Secondary emphasis box | `.highlight.gold` with `--csp-yellow` | Study design, contrast labels, selected row |
| Quiet framed content | `.figure-card`, `.process-step`, `--rule` | Figures, workflow steps, table-like panels |
| Compact state label | `.tag`, `.tag.red`, `.tag.green`, `.tag.gold`, `.tag.opal` | Short labels inside bullets, tables, and boxes |

Keep box backgrounds pale and let a left border, tag, or short label carry the color. Use `--csp-text` for body copy inside boxes; reserve `--csp-red`, `--csp-green`, and `--csp-yellow` for concise emphasis.

## Figure Embedding

For R/cspplot figures:

1. Save plots as PNG: `ggsave("plot.png", width=12, height=5, dpi=200)`.
2. Encode to base64.
3. Replace external paths with `data:image/png;base64,...`.

Python stdlib encoding is enough:

```python
from base64 import b64encode
from pathlib import Path

path = Path("plot.png")
print("data:image/png;base64," + b64encode(path.read_bytes()).decode("ascii"))
```

Recommended figure sizes: full-width `12 x 5-6 in` at 200 dpi; half-width `6-8 x 5 in` at 200 dpi. Keep rendered images under about 540px tall inside a slide so headings and footnotes fit.

## Quality Bar

- Fixed 1280x720 slide dimensions; no `vw`, `vh`, `clamp()`, or mobile breakpoints for primary slide geometry.
- No scrollable slide content. If content overflows, split the slide.
- Slides use white backgrounds by default. Do not use dark title or section slides for CSP LaTeX fidelity.
- Content slide titles get the left blue bar; section slides get the diagonal line/octagon composition.
- Figures are real outputs or meaningful placeholders clearly marked for replacement.
- Use at most two figures on a slide. Put each figure description beside the figure or directly underneath it, and make the description specific enough to explain what the viewer should notice.
- External dependencies are minimized. Do not add MathJax, highlight.js, remote images, or web fonts unless the user accepts the network dependency.
- Tables fit at readable size; dense tables become multiple slides or summary stat cards.
- Every image has useful `alt` text.
- PDF export preserves exact 1280x720 slide size, backgrounds, and page breaks. Keep `@page { size: 1280px 720px; margin: 0; }`; using inch-based page sizes leaves extra blank PDF space.

## Validation

Before final delivery:

1. Open the HTML in a browser and inspect title, first content slide, densest slide, and final slide.
2. Check no placeholder text remains unless it is intentionally a template:
   `rg "TODO|Your Name|Placeholder|lorem|FIXME" path/to/deck.html`
3. Refresh the sibling PDF with `scripts/refresh-pdfs.sh`; confirm the `.pdf` timestamp is newer than the `.html`.
4. Review the refreshed PDF or render representative PDF pages for visual inspection.
5. For substantial visual edits, take screenshots at 1280x720 and verify there is no clipping or unintended scroll.

## Common Mistakes

| Mistake | Fix |
| --- | --- |
| Treating the deck like a responsive webpage | Restore fixed 1280x720 slides and split overflowing content |
| Using blue/purple/red generic branding | Use the LaTeX theme aliases above |
| Making dark title or section slides | Use the white LaTeX Beamer style with blue geometric accents |
| Putting slide numbers on the lower right | Move frame numbers to the lower left |
| Linking local image files in the final deliverable | Embed base64 data URIs |
| Adding dense prose blocks | Convert to bullets, highlights, figures, or multiple slides |
| Hardcoding new box colors | Use the box and tag classes or the CSP variables |
| Depending on CDN libraries by default | Use plain HTML/CSS unless the task requires the library |
| Claiming accessibility or PDF quality without checking | Verify keyboard/print behavior and visual output |
| Editing HTML without refreshing PDF | Run `scripts/refresh-pdfs.sh` for each changed deck |
| Changing `@page` to `16in 9in` | Keep `1280px 720px` so the fixed CSS slide fills the PDF page |
