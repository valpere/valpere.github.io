# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal GitHub Pages site (valpere.github.io) built with Jekyll using the Minima theme (solarized-light skin). It serves as a portfolio and projects showcase site.

## Commands

```bash
# Install dependencies
bundle install

# Serve locally with live reload
bundle exec jekyll serve

# Build static site
bundle exec jekyll build
```

The built site outputs to `_site/` (excluded from git).

## Architecture

The site uses Jekyll's standard content model:

- **`index.md`** — Home page (`layout: home`)
- **`about.md`** — About page (`layout: page`)
- **`projects/index.md`** — Projects listing page; rendered by `_layouts/projects-index.html`, which iterates `site.data.projects` (i.e. `_data/projects.yml` is the source of truth, not file-presence in `projects/`)
- **`portfolio/index.md`** — Portfolio/work history listing page; same data-driven pattern from `_data/portfolio.yml`
- **`projects/*.md`** — Individual detailed project pages (one per project, plus `-ua.md` Ukrainian variants)

To add a new project: add an entry to `_data/projects.yml` (with `slug`, `title`, `title_uk`, `permalink`, `hero_image`, etc.) AND create the matching `projects/<slug>.md` and `projects/<slug>-ua.md` files. The index page is driven by the yml entry, but the detail pages are still required as separate `.md` files.

`slug:` in the yml does **not** drive the filename or URL — the `permalink:` front matter of the matching `.md` does. Four historical mismatches are accepted legacy: `datascrapexter` → `data_scrapexter.md`, `maiche` → `mai_che.md`, `gootrago` → `cli_google_translator.md`, `testwigr` → `twitter_like_api.md`. Don't rename them without an explicit ask (a rename changes both the filename and the `permalink:`).

- **`demos/endorphin-motion/`** — source of the Next.js static-export demo published at `/endorphin-demo/` (excluded from Jekyll in `_config.yml`). The Pages workflow builds it with `NEXT_PUBLIC_BASE_PATH=/endorphin-demo` and copies `out/` into `_site/endorphin-demo/` after the Jekyll build (Jekyll would drop `_next`). It is noindex and not linked from the site.

### Bilingual Content Pattern

Each project has two versions:
- `projects/<name>.md` — English version
- `projects/<name>-ua.md` — Ukrainian version

The `projects/index.md` listing renders summaries from `_data/projects.yml` (the `summary_en` / `summary_uk` fields) and links to the detailed pages via `[More detailed](/projects/<name>/)`.

### Language metadata (SEO)

- `<html lang>` comes from `site.active_lang`; `_plugins/localized_front_matter.rb` runs before each page renders and, for the language being built, applies `title_uk` / `description_uk` front matter over `title` / `description`, sets `locale` (og:locale), `canonical_url` and `i18n_urls` (hreflang pairs, emitted in `_layouts/default.html` with `static_href` so jekyll-polyglot does not rewrite them).
- Pages that share one source file between languages (home, portfolio, projects, blog, mvb) need `title_uk`, `description` and `description_uk` in front matter; pages with a `-ua.md` twin carry their own `title` / `description` in each file.
- `{% seo %}` (jekyll-seo-tag) is the only emitter of `<title>`, description, canonical and og tags; do not add a second `<title>` or `{% I18n_Headers %}` (duplicate canonical, wrong x-default).

### Navigation

Controlled in **`_data/nav.yml`** (not in `_config.yml`). Each entry has `label`, `label_uk`, and `url`:

```yaml
- label: "Home"
  label_uk: "Головна"
  url: "/"
```

The current nav entries (as of last edit): Home, About, Portfolio, Projects, Scan (`/scan/`), Audit (`/audit/`), Briefs (`/mvb/`), Blog (`/blog/`).

### Funnel pages, cases schema and the machine-readable layer

All copy of these pages is data, one source for the page, the JSON-LD and the `.md` mirror (EN + UK in the same record, `_en` / `_uk` keys; pages with a shared source file carry `title_uk` / `description_uk` in front matter):

- **`/audit/`** (layout `audit`): copy in `_data/audit.yml`; price and term in **`_data/offer.yml`** (one place, quoted by every page that mentions them; the price is a working guideline).
- **`/scan/`** (layout `scan`): 100% client-side. The whole model is `_data/scan.yml` (questions, `share` of an operation that can be automated, `kind` code/ai, `tags`, UI strings); the layout embeds it as JSON and runs inline JS. Savings = hours/week × 4.33 × average share; architecture comes from the `kind`s of the chosen operations; matching cases come from tag overlap with `scan_tags` in `cases.yml`.
- **`/for/<id>/`** (layout `vertical`, three pages): copy in `_data/verticals.yml`; the cases shown are the `cases.yml` records with that `vertical:`.
- **Home**: copy in `_data/home.yml` (hero, "First on myself", cases heading, "How we work", CTA band); the cases grid reads `_data/cases.yml`; `_includes/cta-band.html` is used twice.
- **`_data/cases.yml`**: structured records for the top cases (joined to `portfolio.yml` by `slug`): pain, one-line flow (steps split on ` → `), net-ROI formula (variables only, never a promised figure), outcome (only numbers already measured and published on the case page), example card, guarantees, `scan_tags`, `vertical`. A record makes `_includes/case-block.html` appear on `/portfolio/<slug>/` and a CreativeWork JSON-LD; URLs of the case pages do not change. Reuse the same numbers/wording as the case page, do not invent.
- **`_data/faq.yml`**: one FAQ block per key (`home`, `audit`); a page opts in with `faq_key:` and gets both the visible list (`_includes/faq-block.html`) and FAQPage JSON-LD from the same data.
- **JSON-LD**: `_includes/jsonld.html` (Person + WebSite on home, Service on `/audit/`, CreativeWork on cased portfolio items, FAQPage on `faq_key` pages); seo-tag adds the WebPage block.
- **Machine-readable layer**: `llms.txt` (one bilingual index, excluded from polyglot localization) and `_plugins/markdown_mirrors.rb`, which in `:post_write` writes `/cases.json`, `.md` mirrors of every portfolio page (from the page sources) and of home, audit, scan and the verticals (EN at the root, UK under `/uk/`, front matter `title`, `description`, `url`, `language`). A new page with data-driven copy needs its mirror added to that plugin.
- URL scheme: EN has no prefix, UK is under `/uk/` (never `/en/`); languages are only `en` and `uk`, hreflang `en` / `uk` / `x-default`. `/portfolio/<slug>-ua/` URLs never existed.

### Theme / Styling

- Site shell, home and list pages (home, about/`page`, portfolio, projects, briefs, blog index) use the town.com-style design in `_sass/_town.scss` (`--t-*` tokens, `t-*` classes; Roboto Slab + Onest from Google Fonts; dark mode follows the OS and applies only under `body.town`).
- Detail pages (`portfolio-item`, `project`, `post`, `blog-category`) use the same town design (`t-crumbs`, `t-facts`, `t-hero-img`, `t-detail`/`t-toc`, `t-postnav` in `_sass/_town.scss`; markdown bodies render through `.t-prose`). `_layouts/default.html` `town_layouts` lists every town layout; the whole site styles through `_sass/_town.scss` alone (it also holds the zero-specificity reset/base; legacy `_tokens`, `_base`, `_layout`, `_components`, `_pages` were removed).
- Home copy lives in `_data/home.yml`; Ukrainian role/period strings for portfolio cards come from `_data/i18n.yml` (`localized-role.html`, `localized-period.html`), so `portfolio.yml` needs no `role_uk` / `period_uk`.
- Cards and rows: `_includes/town-card.html` (portfolio), `town-row.html` (projects), `town-brief.html` (briefs).
- Portfolio cards: `client` is "slug — descriptor"; `town-card.html` splits on ` — ` (slug label + title; no separator keeps the whole string as title). The title link is stretched over the card. Each `portfolio.yml` entry needs a `category:` from `_data/portfolio-categories.yml`; the filter chips on `/portfolio/` are hidden until JS runs.
- Custom SCSS goes in `_sass/`; custom HTML partials go in `_includes/`

### Assets

- `assets/images/` — Site-wide images
- `projects/assets/images/<project-name>/` — Per-project images
- `portfolio/assets/images/<client-name>/` — Per-portfolio images

Image filenames follow the pattern: `<description>-<sequence>-<width>x<height>.<ext>` for content images. Accepted variants: portfolio card heroes use `hero-<width>x<height>.png` / `hero-uk-<width>x<height>.png`; OG cards use `og-card.png` / `og-card-uk.png` (always 1200×630); SVG sources are exempt from dimensions.

- `hero_image` / `hero_image_uk` in `_data/projects.yml` and `_data/portfolio.yml` are **optional** — `project-card.html`, `portfolio-card.html` and `portfolio-item.html` guard on an empty value, so omitting one is supported, not a missing-asset bug.
- A `-ua.md` page may carry its own `image:` frontmatter (e.g. `gym-ops-platform-ua`, `sales-crm-platform-ua`) that differs from its English sibling — intentional.

### Reviewer guidance

Image binaries are tracked in git but invisible in a text diff. When reviewing a PR (`/fix-review`, `/code-review`), assume referenced images exist on disk — do not raise "PNG missing from diff" as a finding; verify with `ls`/`git ls-files` if in doubt.
