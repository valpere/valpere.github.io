---
layout: portfolio-item
title: "horoshop-automation — Horoshop E-Commerce Automation: Supplier Feeds, Pricing & Multi-Store Sync"
permalink: /portfolio/horoshop-automation/
image: /portfolio/assets/images/horoshop-automation/hero-0900x0675.png
---

## Overview

Running e-commerce stores on Horoshop with multiple suppliers and manual Excel/XML updates? I build automated catalog pipelines that normalize supplier feeds, apply category/brand margin rules, manage promo prices safely, and keep inventory synced across multiple Horoshop storefronts with anomaly alerts.

What I implement for Horoshop:

1. Supplier price list consolidation: automatic collection from Excel, CSV, XML/YML and Google Sheets, article number (SKU) normalization, duplicates and mismatches put into a separate report before import.
2. Price and promo management: flexible markup formulas by brand or category, safe removal of old discounts, setting new promo prices and availability statuses.
3. Sync between Horoshop stores: exchange of prices, stock and promos for shared categories between the main and additional sites through the Horoshop API or automated export-import.
4. Catalog safety: backups before every large update, control of abnormal price jumps and a daily summary of changes in Telegram.

Result: accurate prices and stock without manual routine and human error.

---

## Target audience (ICP)

Owners of Horoshop stores with 2–20 suppliers, chains with several Horoshop stores, SEO / PPC agencies working as subcontractors.

---

## Packages (indicative)

- *One-Time Catalog & Promo Sync (2 days / 3500–5500 UAH):* a one-off consolidation of price lists by article number, removal of old promos and launch of new ones, price and stock update and sync of the second store.
- *Automated Supplier Pipeline (3–5 days / 8000–16000 UAH):* a regular script or service importing from several sources (Excel / CSV / XML / API), markup rules, protection from false matches and Telegram reports.

## Typical symptoms ("client pain")

- 4–10 suppliers send price lists in different formats; updating prices and stock takes half a day by hand.
- An import accidentally overwrites promo prices, or a product becomes "in stock" at a zero price.
- The company has two Horoshop stores with shared categories, and their prices keep drifting apart.

## Detailed engineering checklist of work

1. Audit of the current article numbers (`SKU`), variants and the Horoshop export structure.
2. Connectors to supplier sources (HTTP XML/YML, Google Sheets, Excel / CSV email attachments).
3. Normalization and mapping, with unrecognized SKUs moved to a "for review" report (nothing is updated blindly).
4. Pricing rules (recommended retail price, minimum margin, rounding, old price for promos) and protection from jumps such as `-90%`.
5. Sync with the linked Horoshop store (one-way or by category) and a catalog backup before the run.

## Before → After

| Measure | Manual update | Automated pipeline |
| :--- | :--- | :--- |
| Time to update 4+ price lists | 3–6 hours by hand | 2–5 minutes on a schedule |
| Risk of a price or article error | High (human factor) | Blocked by the mismatch report and anomaly threshold |
| Second site sync | Double work for managers | Automatic for shared categories |

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/horoshop-automation/horoshop-automation-flow-en-1-361x417.png)

## Artifacts for the client (Deliverables)

- A price consolidation script or service with run instructions, or a configured cron job on a VPS.
- A catalog backup before the update and a log of all price and stock changes.

## Stack

`Horoshop` · `Horoshop API` · `XML` · `YML` · `CSV` · `Excel` · `Python` · `Go` · `Stock synchronization` · `Supplier price lists`
