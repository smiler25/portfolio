# Personal Page with Projects

**Date:** 2026-07-11
**Goal:** A single-page personal site presenting who the author is, a curated grid of projects, and contact links. Plain static files, hosted on GitHub Pages. Visual design comes from the user-provided `portfolio.html` template; project content is data-driven via `projects.json`.

## Context / decisions

- **Plain HTML/CSS/JS, no build step** — user preference; the repo is the deployable artifact.
- **Template: "Studio Morgan" `portfolio.html` (provided by user, v2)** — light/beige palette, Space Grotesk + Inter, brutalist-leaning cards with hard shadows, reveal-on-scroll. *(v1 was a dark "Alex Morgan" theme; user replaced it mid-implementation and chose the new one.)* Split into `index.html` + `css/style.css` + `js/main.js` with visuals kept identical.
- **Single page**, sections per template: hero (label chip, name, bio, status/contact meta row), projects grid, downloads list, footer.
- **Projects live in `projects.json`**, rendered by vanilla JS into the template's card markup — adding a project means adding a JSON entry, no HTML edits.
- **A card holds one or two projects.** Dual card = diagonal split (`.card.double`): left triangle links to the first project, right to the second; halves are solid template colors (no images), each with an uppercase label, title, and hover arrow, plus a **shared description strip below the split**.
- **No images anywhere** — the v2 template is typography-only; the `image` field from v1 was dropped.
- **Single cards carry a `tag`** (category eyebrow, e.g. "Web Application") — template renders it above the title.
- **Section count is computed** — "NN works" in the projects header comes from the JSON array length, zero-padded, matching the template's "06 works".
- **Primary link rule** — a card's link ("View case study", split halves) goes to `demo` if present, else `repo`.
- **Downloads section stays hardcoded in HTML** — changes rarely, not project data.
- **Hosting: GitHub Pages** — relative paths only (works under `username.github.io/<repo>/` subpaths).
- **Placeholder content** — template's example identity/projects kept as placeholders; user swaps in real content later.
- `fetch()` of local JSON doesn't work over `file://`, so local preview needs a static server — covered by `make start`.
- Template quirk kept as-is: split-card titles can overlap at mid grid widths (present in the original template too).

## Approach

Flat file layout at repo root:

- `index.html` — template markup with the hardcoded project cards removed; empty `.projects-grid` plus a `<noscript>` fallback. Hero, downloads, footer as in the template; sections got `id`s so the footer "Projects" link scrolls.
- `css/style.css` — the template's `<style>` block extracted verbatim.
- `js/main.js` — reveal-on-scroll observer (template's), a guarded in-page-anchor scroll handler (needed because `<base target="_blank">`), and the `projects.json` renderer for single + split cards. Text is HTML-escaped before insertion.
- `projects.json` — the content file.
- `Makefile` — `start` (static server) and `test` (jq-validate `projects.json`).

No frameworks; external requests are Google Fonts only.

## Base structures

`projects.json` — array of cards. A card is either a single project:

```json
{
  "tag": "Web Application",
  "name": "Analytics Dashboard",
  "description": "One or two sentences.",
  "repo": "https://github.com/kolosmiler/project",   // optional
  "demo": "https://example.com"                       // optional
}
```

…or a diagonal split of two projects with a shared description:

```json
{
  "split": [
    { "label": "Project A", "name": "API Client", "repo": "https://…" },
    { "label": "Project B", "name": "CLI Tool",   "repo": "https://…" }
  ],
  "description": "Shared blurb rendered in the strip below the diagonal."
}
```

Order in `split` = left half, right half.

## Tasks

- [x] Split `portfolio.html` into `index.html`, `css/style.css`, `js/main.js` — visuals unchanged
- [x] Empty the projects grid in `index.html`; add `<noscript>` fallback
- [x] Extend `js/main.js` to fetch `projects.json` and render single + split cards, set the works count
- [x] Create `projects.json` with the template's example projects as placeholders (incl. both split cards)
- [x] Create `Makefile` with `start` and `test` targets
- [x] Verify rendered page matches `portfolio.html` in the browser (screenshots, console clean); drop `portfolio.html`
- [ ] Init git repo, first commit *(user: create GitHub repo, enable Pages)*
- [ ] User: replace placeholder identity, contact links, download files, and projects

## Out of scope

- Blog, multi-page structure, per-project detail pages (footer "About"/"Blog" links stay placeholders)
- Live GitHub API integration for the projects list
- Images on cards (v2 template is typography-only; v1's image support was removed)
- Analytics, contact forms, custom domain setup
