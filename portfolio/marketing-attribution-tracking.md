---
layout: portfolio-item
title: "marketing-attribution-tracking — End-to-End Marketing Attribution & Server-Side Tracking (Google Ads, GA4, GTM, CRM)"
permalink: /portfolio/marketing-attribution-tracking/
image: /portfolio/assets/images/marketing-attribution-tracking/hero-0900x0675.png
---

## Overview

Seeing conversion discrepancies between Google Ads, GA4, and your actual CRM revenue? Missing gclid parameters, duplicate purchase events, and unattributed phone calls silently break automated bidding.

I build reliable, server-side attribution pipelines: auditing GTM/GA4 and Enhanced Conversions, capturing UTM/gclid/client_id across forms and call-tracking, syncing them into your CRM, and pushing confirmed offline conversions back into Google Ads and Meta CAPI.

What I set up turnkey:

1. Correct tracking in GTM and GA4: tag audit, Enhanced Ecommerce (product view, cart, checkout start, purchase with the exact amount and currency), removal of duplicate events.
2. Enhanced Conversions and Consent Mode v2: hashed contact data passed for precise matching in Google Ads without losing attribution on iOS and with blockers.
3. Linking the site and call tracking to the CRM: `gclid`, `fbclid`, `client_id` and UTM captured on a site lead and on a call (Ringostat, Binotel) and passed to KeyCRM or SalesDrive.
4. Offline conversions back into advertising: an automatic backend bridge that sends only confirmed and paid orders from the CRM to Google Ads and the Meta Conversion API.

Result: Google Ads and Meta see the real revenue from each campaign instead of phantom clicks.

---

## Target audience (ICP)

Online stores, service companies and PPC agencies whose conversions in GA4 or Google Ads differ from real sales in the CRM, or who lose the source of calls and leads.

---

## Packages (indicative)

- *Analytics & Tracking Audit (1–2 days / 3500–5000 UAH or $120–160):* audit of GTM, GA4, Enhanced Conversions and Consent Mode, search for duplicate conversions and lost UTM / gclid.
- *Full Attribution Pipeline (3–5 days / 8000–16000 UAH or $250–500):* passing `gclid` / `fbclid` / UTM through forms and call tracking (Ringostat / Binotel) into KeyCRM / SalesDrive, plus sending offline conversions back to Google Ads / Meta CAPI.

## Typical symptoms ("client pain")

- Google Ads shows 50 conversions while the CRM has 18 real deals: some events fire twice or on opening the thank-you page without payment.
- A customer came from an ad, browsed 4 pages, called, and arrived in the CRM with no source ("Direct").
- Offline orders confirmed by a manager over the phone never get back into Google Ads to train PMax / Search.

## Detailed engineering checklist of work

1. **GTM and GA4:** audit of `dataLayer` and the `view_item`, `add_to_cart`, `begin_checkout`, `purchase` events, `transaction_id` deduplication, currency and value checks.
2. **Cookie / storage attribution:** keeping `gclid`, `gbraid`, `wbraid`, `fbclid`, `utm_*` and the `_ga` client_id in a first-party cookie / localStorage along the whole user path.
3. **Call tracking and forms:** hidden fields in order forms and mapping of Ringostat / Binotel sessions into KeyCRM / SalesDrive deal fields.
4. **Server bridge for offline conversions:** a CRM webhook on status change to "Paid / Completed" → deduplication → sending to the Google Ads Offline Conversion Import API and Meta Conversions API.

## Before → After

| Measure | Before setup | After implementation |
| :--- | :--- | :--- |
| GA4 vs CRM discrepancy | 30–60% (duplicates, lost calls) | Under 5% (deduplication by deal ID) |
| Attribution of calls and forms | No `gclid`, or lost on navigation | 100% of UTM / click IDs kept in the CRM |
| Google Ads / Meta training | On clicks and fake leads | On real confirmed payments |

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/marketing-attribution-tracking/marketing-attribution-tracking-flow-en-1-706x774.png)

## Artifacts for the client (Deliverables)

1. A configured GTM container, a verified `dataLayer` and a report from Tag Assistant / GA4 DebugView.
2. A script or microservice collecting the parameters and exporting offline conversions back from the CRM.
3. A table of test scenarios (form, quick order, cart, call, return).

## Typical real findings (anonymized patterns)

- The `purchase` event hangs on loading of the `/thank-you/` page, and every tab refresh by the customer draws a new purchase of the same amount in Google Ads.
- The CRM webhook fires on lead creation but does not pass the actual receipt after a manager edits the order.

## Stack

`Google Ads` · `Google Analytics 4` · `Google Tag Manager` · `Enhanced Conversions` · `Consent Mode v2` · `Ringostat` · `KeyCRM` · `SalesDrive` · `Meta CAPI` · `Go` · `Python`
