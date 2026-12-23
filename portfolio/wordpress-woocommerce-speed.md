---
layout: portfolio-item
title: "wordpress-woocommerce-speed — WordPress & WooCommerce Speed Optimization, Caching, WPML & LMS Engineering"
permalink: /portfolio/wordpress-woocommerce-speed/
image: /portfolio/assets/images/wordpress-woocommerce-speed/hero-0900x0675.png
---

## Overview

Slow WordPress/WooCommerce site weighed down by Elementor and WPML, or launching a course portal that needs reliable automated payments?

I optimize WordPress performance at the server, database, and asset layers (Redis, Nginx, SQL tuning, Core Web Vitals) and engineer custom WooCommerce/LMS workflows on staging—without breaking your existing layout.

What I do:

1. Speed and Core Web Vitals: audit of bottlenecks (TTFB, LCP, INP, CLS), server caching and Redis Object Cache setup, slow SQL query optimization, deferred script loading, WebP without loss of quality.
2. Changes without risk to production: work through a staging copy, fixes to WooCommerce checkout, filters, lead forms and correct WPML multilingual sync.
3. Online schools and member areas (LMS): course catalog, student accounts, protected video hosting (Bunny Stream), PDF materials, automatic certificate generation and instant access after payment (WayForPay, Monobank, LiqPay).

Result: a fast, stable WordPress site with a clean cache, working multilingual content and painless updates.

---

## Target audience (ICP)

Owners of service sites, WooCommerce stores and WordPress online schools whose site is slow (especially with Elementor + WPML), whose translations break, whose mobile PageSpeed drops, or who need member areas and automated payments.

---

## Packages (indicative)

- *Speed & Technical Optimization (2–4 days / 6000–10000 UAH or $180–300):* caching, database, WebP and Elementor / WPML script optimization, form and filter improvements without breaking the design.
- *WooCommerce / LMS Build (7–14 days / 15000–27000 UAH or $450–800):* launch of a catalog or online school with accounts, automated payments (WayForPay / Monobank / LiqPay), certificates and integrations.

## Typical symptoms ("client pain")

- Mobile PageSpeed `25–45`, `TTFB > 1.5 s` because of heavy WPML + WooCommerce queries and dozens of plugins.
- After another plugin update the layout breaks, a form stops sending leads or translations drift.
- An online school on WordPress is needed, but it is unclear how to protect video from downloading and set up automatic access after payment.

## Detailed engineering checklist of work

1. Staging copy deployment and a full backup.
2. Profiling of plugins and SQL queries (`Query Monitor`, slow log), move to PHP 8.2 / 8.3 + OPcache + Redis.
3. `wp_options` cleanup (autoloaded transients), full-page cache setup without breaking the cart and WPML language cookies.
4. Elementor CSS / JS optimization, critical CSS, WebP and image sizes.
5. For LMS: payment gateway integration, Bunny Stream, automatic certificate issuing and Telegram alerts.

## Before → After

| Metric | Before optimization | After the work |
| :--- | :--- | :--- |
| Server response time (TTFB) | 1200–2500 ms | 150–350 ms |
| Mobile PageSpeed | 25–45 | 75–92+ (no loss of functionality) |
| Updates and changes | Live, risking a "white screen" | Staging → Smoke Test → Production |

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/wordpress-woocommerce-speed/wordpress-woocommerce-speed-flow-en-1-720x329.png)

## Artifacts for the client (Deliverables)

- A before / after report on PageSpeed, TTFB and disabled or replaced surplus plugins.
- Updated cache and database configuration and tested form, checkout and payment scenarios.

## Stack

`WordPress` · `WooCommerce` · `Elementor` · `WPML` · `Redis` · `Nginx` · `PageSpeed Insights` · `Core Web Vitals` · `PHP 8` · `LMS`
