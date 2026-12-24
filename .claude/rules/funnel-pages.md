---
paths:
  - "_data/{audit,offer,scan,home,cases,faq,verticals}.yml"
  - "_layouts/**"
  - "_includes/**"
  - "_plugins/**"
  - "llms.txt"
---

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

