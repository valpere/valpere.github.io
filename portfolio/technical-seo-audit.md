---
layout: portfolio-item
title: "technical-seo-audit — Technical SEO, Performance & Site Health Audit (Crawl, CWV, 301, Security)"
permalink: /portfolio/technical-seo-audit/
image: /portfolio/assets/images/technical-seo-audit/hero-0900x0530.png
---

## Overview

Traffic plateaued after a redesign or platform migration? Hidden technical debt—broken 301 chains, indexable filter duplicates, hreflang mismatches, uncached HTML, and bloated assets—quietly kills organic rankings.

I perform engineering-grade Technical SEO & performance audits (covering full URL crawls, Core Web Vitals, server/cache config, and exposed files), delivering a prioritized fix-ready report—and I can also implement the technical fixes directly on WordPress, OpenCart, Shopify, or custom stacks.

What the audit includes:

1. Full crawl and indexing: response codes (404, 5xx, surplus 301 / 302), broken links, redirect chains, canonical, duplicate pages, `robots.txt`, `sitemap.xml`, filter and pagination pages.
2. Languages and structure: hreflang pairs and imbalance between language versions, meta tags (Title, Description), H1–H6 hierarchy, Alt attributes, Schema.org markup and Open Graph.
3. Speed and Core Web Vitals: PageSpeed Insights (LCP, INP, CLS) on mobile and desktop, HTML and static caching (Nginx, Redis), surplus CSS and JS, image optimization (WebP).
4. Functionality and technical security: lead forms, responsiveness, JavaScript errors in the browser, SSL, HTTP security headers and exposed service files.

Result: a structured table that clearly separates critical errors from recommendations, with links to the problem pages, screenshots and a ready specification for implementation. I can also implement the technical fixes on WordPress, OpenCart, Shopify or custom stacks.

---

## Target audience (ICP)

Owners of online stores and company sites whose organic traffic falls or does not grow, whose pages open slowly, who are planning or have done a migration, or who have trouble with two language versions.

---

## Packages (indicative)

- *Technical & SEO Audit (2 days / 2500–5000 UAH or $80–150):* a full crawl, every technical, indexing, speed and security error, and a prioritized report.
- *Audit + Technical Fixes (3–5 days / 6000–12000 UAH or $200–400):* the audit plus fixes in the CMS, template or Nginx (redirects, canonical, caching, WebP, meta templates, security headers).

---

## Typical symptoms ("client pain")

- Content is published and ads run, but the site is indexed poorly by Google or sagged after an update or a move.
- Mobile PageSpeed is in the red zone (`20–45`) and visitors close the page before it loads.
- `sitemap.xml` lists pages with `noindex`, broken `404` pages or `301` redirects, and the two language versions have different page counts with no `hreflang` links.
- Reports from other contractors mix minor advice ("it would be nice to add…") with critical bugs, and it is unclear what to fix first.

---

## Detailed engineering checklist of work

1. **Crawl and HTTP logic:**
   - Export of every URL from `sitemap.xml` plus a full crawl of the site.
   - Checks of `http → https`, `www → non-www` and missing pages with and without a slash (to catch a surplus `301` before a `404`).
   - Detection of looped and multi-step redirects (`301 → 301 → 200`).
2. **Indexing and duplicates:**
   - `sitemap.xml` compared with real response codes and the `robots` meta tag (`noindex` must not be in the sitemap).
   - `canonical` checks (self-canonical, pagination, GET parameters, filters).
   - `robots.txt` checks (current rules, the obsolete `Host:` directive, the correct Sitemap path).
3. **Languages and page semantics:**
   - Cross-check of `hreflang` (`uk` / `ru` / `en` / `x-default`) and a count of "orphan" pages without a translation.
   - Search for empty or duplicated `Title` and `Description`, missing or multiple `H1`, images without `alt`, `Schema.org` errors (including `http://schema.org` on HTTPS sites) and Open Graph.
4. **Performance (CWV + server):**
   - `Cache-Control` audit (public sites often send `private, must-revalidate`, which kills the cache).
   - CSS and JS weight, loading order, unconverted JPG / PNG / GIF next to WebP.
5. **Functionality and security:**
   - Forms, menus, mobile responsiveness, JavaScript errors in the browser console.
   - Exposed service files (`composer.json`, backups, export directories) and security headers.

---

## Before → After

| Parameter | Typical picture before the audit | After the fix plan is implemented |
| :--- | :--- | :--- |
| `sitemap.xml` indexing | 5–10% of addresses in the map are `404`, `301` or `noindex` | 100% clean canonical `200 OK` pages |
| 404 handling without a slash | `/missing → 301 → /missing/ → 404` | A direct `404` in 1 request (crawl budget saved) |
| Language versions (`hreflang`) | Page imbalance, broken or missing pairs | Full reciprocal links and a correct `x-default` |
| Caching and media | `Cache-Control: private`, 40% of photos without WebP | Public caching and full WebP / lazy-loading optimization |
| Server hygiene | Exposed `composer.json` / export directories | Closed in Nginx, `HSTS` / `X-Frame-Options` on |

---

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/technical-seo-audit/technical-seo-audit-flow-en-1-1400x620.png)

## Artifacts for the client (Deliverables)

1. **An error table** (Google Sheets / XLSX / HTML) with priority filters (`Critical`, `High`, `Medium`, `Low`), URL lists, screenshots and the exact way to fix each.
2. **A clear split:** a separate tab of real technical errors and a separate tab of improvement recommendations.
3. **A package of ready patches (optional, stage 2):** `301` rules for Nginx or Apache, a corrected `robots.txt`, security headers.

---

## Typical real findings (anonymized patterns)

- *"A surplus 301 before a 404":* the trailing-slash rule fires before the check that the page exists, so Googlebot makes two requests for every broken address.
- *"An invisible, slowing `Cache-Control: private`":* the CMS sends a private cache header on public catalog pages, blocking the CDN and browser cache.
- *"The blind spot of classic SEO audits":* most SEO specialists look only at Screaming Frog and completely miss files answering `200 OK`, such as `/composer.json` or `/assets/export/`.

---

## Stack

`Technical SEO` · `Screaming Frog` · `Google Search Console` · `PageSpeed Insights` · `Core Web Vitals` · `301 Redirects` · `Hreflang` · `Schema.org` · `OpenCart` · `WordPress` · `MODX` · `Horoshop`
