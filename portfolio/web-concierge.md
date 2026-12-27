---
layout: portfolio-item
title: "web-concierge — AI Assistant for Your Website: Catalog Answers and Order Taking"
permalink: /portfolio/web-concierge/
image: /projects/assets/images/shop_concierge/og-card.png
---

## Overview

A shop visitor has a question about price, size or delivery while the manager is offline. A "contact us" form takes hours, and the visitor leaves.

**The web assistant** answers right on the site, with no messenger and nothing to install:

1. **24/7 answers strictly from the catalog:** prices, sizes, colors and delivery terms come from the shop's knowledge base; each answer is checked against the catalog before it is sent.
2. **Orders inside the chat:** model, size or color, city, Nova Poshta branch, phone and payment method — the owner gets a ready order card in Telegram.
3. **Handoff to a manager:** haggling, complaints and unusual requests go to a person.
4. **One catalog for every channel:** the same assistant works [in messengers](/portfolio/shop-concierge/).

---

## Live demo

- [Shop demo in the browser](https://shop.pere.org.ua/demo/?shop=test_sneakers) (test shop *Sneakers Test UA*, in Ukrainian)
- [Service website](https://shop.pere.org.ua/)
- Also: [web assistant for several businesses](https://web.pere.org.ua/) — the same engine in the browser

## Who it is for

Online shops and service businesses with their own site and a price list or catalog that need to answer visitors in the evenings and on weekends.

## Connected for your project

- A widget on your site and a knowledge base of your products or services.
- Orders written to Google Sheets or a CRM (KeyCRM, SalesDrive, KeepinCRM).
- Catalog sync from Google Sheets or a YML/XML feed (Horoshop, Prom, OpenCart).

## Packages (indicative)

- *Stage 1 MVP (7–10 days):* assistant on the site, product knowledge base, order taking, hard cases handed to a manager.
- *Self-Hosted with integrations (14–21 days):* deployment on your VPS, CRM and feeds, improvement on new dialogs.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/web-concierge/web-concierge-flow-en-1-1020x680.png)

## Artifacts

- A configured web assistant with your shop's knowledge base.
- Code and instructions.

## Stack

`Go` · `Web Widget` · `OpenAI API` · `Gemini API` · `Caddy` · `Docker`
