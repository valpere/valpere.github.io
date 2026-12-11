---
layout: project
title: Shop Concierge — AI Assistant for Telegram Shops
description: "An AI assistant for Telegram shops that answers buyers 24/7 strictly from the shop's catalog, takes Nova Poshta orders in the chat and hands the rest to a manager. Live demo in Telegram and in the browser."
image: /projects/assets/images/shop_concierge/og-card.png
permalink: /projects/shop_concierge/
exclude: true
lang: en
lang_alt: /uk/projects/shop_concierge/
---

# Shop Concierge — a 24/7 Assistant That Knows the Shop's Catalog

**Links:**

- [Product site](https://shop.pere.org.ua/)
- [Live demo in the browser](https://shop.pere.org.ua/demo/?shop=test_sneakers) (test shop *Sneakers Test UA*)
- [Live demo in Telegram](https://t.me/shop_concierge_ua_bot?start=shop_test_sneakers)
- [Overview on Telegraph](https://telegra.ph/Pomіchnik-dlya-Telegram-magazinu-247--vіdpovіdaye-po-vashomu-katalogu-і-prijmaye-zamovlennya-12-07) (in Ukrainian)
- [How the demos are built: Auto-Demo Factory](/blog/2026/12/08/auto-demo-factory/)
- Contact: [@val_solo](https://t.me/val_solo)

**Shop Concierge** is an AI assistant for shops that sell through Telegram.
It answers buyers in Ukrainian in 2–4 seconds, around the clock, using only
the shop's real products, prices, sizes and delivery rules, and it takes
the order right in the chat.

---

## The Problem

Most messages a Telegram shop gets are the same few questions: "How much?",
"Do you have size 42?", "How long is the insole?", "Do you ship cash on
delivery?". While the owner is asleep or packing parcels, the buyer does
not wait three hours. They buy in the next channel.

---

## What It Does

- **Answers from the catalog only.** Prices, sizes, colours and delivery
  terms come from the shop's knowledge base. A question outside it
  (bargaining, a complaint, a custom order) goes to a person instead of
  getting an improvised answer.
- **Takes the order in the dialogue.** It collects the model, size or
  variant, city and Nova Poshta branch, phone and payment type, then sends
  the owner a ready order card in Telegram.
- **Understands text and voice messages.** Voice replies are optional.
- **Three front ends, one catalog.** A Telegram bot, a Telegram Mini App and
  a web widget for buyers who arrive from Instagram or TikTok.
- **Catalog from where the shop already keeps it:** its public Telegram
  channel, a Google Sheet or a YML feed.

---

## How It Works

The dialogue engine is the multi-tenant Go core of [v2v](/portfolio/v2v-demo/):
the engine (`v2v-demo`), the Telegram bot (`v2v-bot`), the web widget
(`v2v-web`) and the Mini App (`v2v-tma`), all behind Caddy.

- **One folder per shop.** A tenant is `tenant.json` plus `kb_uk.md`. A new
  or updated shop goes live without restarting the engine.
- **Whole-catalog grounding.** A shop knowledge base of 15–30 products fits
  into the model context in full, so there is no RAG layer to drift: the
  answer is checked against the catalog before it is sent.
- **Deep links per shop.** `?start=shop_<slug>` binds the chat to that
  shop's tenant, greeting and quick prompts.

### Auto-Demo Factory

A personal demo for a specific shop is built before the first conversation
with its owner:

1. **Extract** — read the shop's public channel page (`t.me/s/<channel>`):
   products, prices, sizes, delivery and payment rules, the manager contact.
2. **Compile** — `gpt-4.1-mini` in JSON mode turns it into a tenant in about
   1–2 minutes, for about $0.01–0.02.
3. **Push and smoke-test** — the tenant goes live and an automated check asks
   the engine about a real product, the delivery terms and an off-topic
   question to confirm the grounding and the handoff.

The tooling is a set of small Python stdlib scripts with no third-party
dependencies.

### Guardrails on Every Demo Tenant

| Limit | Value |
|---|---|
| Turns per user | 25 |
| Turns per day | 150 |
| Message length | 500 characters |
| Text-to-speech | off by default |
| Lifetime | 14 days |

A full demo session costs the operator less than $0.02.

---

## Try It

Open the [test shop in Telegram](https://t.me/shop_concierge_ua_bot?start=shop_test_sneakers)
or [in the browser](https://shop.pere.org.ua/demo/?shop=test_sneakers) and ask
*"Do you have Air Force 1 in size 42?"*, *"What are the cash-on-delivery
terms?"*, or place a test order.

A demo on your own products: write to [@val_solo](https://t.me/val_solo) with
a link to your channel.

---

## Tech Stack

| Component | Technology |
|---|---|
| Dialogue engine | Go, multi-tenant, whole-KB grounding |
| Channels | Telegram Bot API, Telegram Mini App, web widget |
| Models | OpenAI `gpt-4.1-mini`, Gemini Flash |
| Delivery | Caddy reverse proxy |
| Demo factory | Python stdlib scripts, JSON mode |
