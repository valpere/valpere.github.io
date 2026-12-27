---
layout: portfolio-item
title: "seo-implementation-opencart — Technical SEO Fixes Implementation: 301, hreflang, Schema.org (OpenCart / WordPress)"
permalink: /portfolio/seo-implementation-opencart/
---

## Overview

You already have an SEO audit or a task list from a specialist, but the fixes are still not done: redirects loop, `hreflang` and `canonical` contradict each other, product markup has errors.

I carry out a ready SEO task list at code and server level:

1. **301 redirects without loops or chains** (nginx / Apache), from a table of old and new URLs.
2. **`hreflang` and `canonical`** for language versions, pagination and filters.
3. **Schema.org** (Product, Offer, BreadcrumbList) as valid JSON-LD.
4. **OpenCart changes through OCMOD** without touching the core; a child theme or plugin on WordPress.
5. **Verification:** a re-crawl and a before/after report for every item of the task.

No audit yet? We start with a [technical and SEO audit](/portfolio/technical-seo-audit/).

---

## Who it is for

Shop and site owners with a ready SEO task list; SEO specialists and agencies that need a developer.

## Packages (indicative)

- *Fix pack (2–4 days):* redirects, `canonical`, `hreflang`, basic markup.
- *Full task list (5–10 days):* every item, including modules and templates.

## Typical symptoms

- Rankings dropped after a site move.
- Search Console reports redirect, duplicate and markup errors.
- The SEO specialist wrote the task and nobody can do it.

## Engineering checklist

1. Task review and a backup of the site and database.
2. Changes on a copy or with a rollback path.
3. Redirects checked for loops and chains.
4. `canonical`, `hreflang`, JSON-LD checked with validators.
5. Re-crawl and report.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/seo-implementation-opencart/seo-implementation-opencart-flow-en-1-300x860.png)

## Artifacts

- OCMOD modifications or a plugin, and the redirect config.
- A before/after report.

## Stack

`OpenCart` · `OCMOD` · `WordPress` · `PHP` · `nginx` · `Schema.org` · `hreflang` · `Screaming Frog` · `Google Search Console`
