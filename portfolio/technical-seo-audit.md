---
layout: portfolio-item
title: "technical-seo-audit — Technical SEO, Performance and Site Health Audit"
permalink: /portfolio/technical-seo-audit/
image: /portfolio/assets/images/technical-seo-audit/hero-0900x0530.png
---

## Overview

For stores and company sites where traffic stalled after a redesign or a platform migration. Hidden technical debt such as broken 301 chains, indexable filter duplicates, hreflang mismatches, uncached HTML and heavy assets quietly costs rankings. The audit covers a full URL crawl, Core Web Vitals, server and cache configuration and exposed files, and ends in a prioritized report. I can also implement the fixes on WordPress, OpenCart, MODX, Horoshop, Shopify or a custom stack.

---

## Typical symptoms

- Content is published and ads run, but the site is indexed poorly or dropped after an update or a move.
- Mobile PageSpeed in the red zone (20–45).
- `sitemap.xml` lists `noindex`, `404` or redirecting pages, and the language versions differ in page count with no hreflang links.
- Earlier reports mix minor suggestions with critical bugs, so it is unclear what to fix first.

---

## What gets checked

1. **Crawl and HTTP logic.** Every URL from the sitemap plus a full crawl; `http → https` and `www` rules; redirect chains and loops.
2. **Indexing and duplicates.** Sitemap against real status codes and `robots` meta, canonicals, pagination and filter parameters, `robots.txt`.
3. **Languages and page structure.** hreflang pairs and pages without a translation, titles, descriptions, headings, `alt` text, Schema.org and Open Graph.
4. **Performance.** PageSpeed Insights (LCP, INP, CLS), `Cache-Control`, CSS and JS weight, images without WebP.
5. **Function and safety.** Forms, menus, mobile layout, JavaScript errors, exposed service files and security headers.

---

## Before and after

| Area | Typical state | After the fix plan |
|---|---|---|
| Sitemap | 5–10% of addresses are `404`, `301` or `noindex` | Only canonical `200 OK` pages |
| Missing page without a slash | `301`, then `404` | A direct `404` in one request |
| Language versions | Uneven, with broken or missing pairs | Reciprocal links and a correct `x-default` |
| Caching and images | `Cache-Control: private`, many images not in WebP | Public caching, WebP and lazy loading |
| Server hygiene | `composer.json` or export folders open | Closed in Nginx, security headers on |

---

## Deliverables

1. A table of errors with priorities, URL lists, screenshots and the exact fix.
2. Errors and improvement suggestions kept on separate tabs.
3. Optionally, ready patches: Nginx or Apache `301` rules, a corrected `robots.txt`, security headers.

---

## Patterns from practice

- **An extra 301 before a 404.** The trailing-slash rule runs before the page is checked, so crawlers make two requests for every broken address.
- **A hidden `Cache-Control: private`.** The CMS sends it on public catalog pages and blocks CDN and browser caching.
- **A blind spot of classic SEO audits.** A crawler-only audit misses files such as `/composer.json` or export folders answering `200 OK`.

Related: [web-security-audit](/portfolio/web-security-audit/) · [zero-downtime-migration](/portfolio/zero-downtime-migration/).

---

## Packages

- **Technical and SEO Audit** (2 days, $80–150): full crawl, all technical, indexing, speed and security errors, and a prioritized report.
- **Audit and Technical Fixes** (3–5 days, $200–400): the audit plus fixes in the CMS, template or Nginx: redirects, canonical, caching, WebP, meta templates, security headers.

---

## Stack

`Screaming Frog` · `Google Search Console` · `PageSpeed Insights` · `Core Web Vitals` · `301 redirects` · `hreflang` · `Schema.org` · `OpenCart` · `WordPress` · `MODX` · `Horoshop`
