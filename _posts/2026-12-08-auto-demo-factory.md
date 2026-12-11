---
layout: post
title: "Auto-Demo Factory: Building a $0.01 Personalized AI Shop Concierge in 2 Minutes"
date: 2026-12-08
permalink: /blog/2026/12/08/auto-demo-factory/
category: deep-dive
tags: [go, telegram, ai-agents, e-commerce, llm, automation]
lang: en
description: "How a public Telegram shop channel becomes a working AI shop assistant in 1–2 minutes for about a cent: extraction, tenant compilation, guardrails and a smoke test, plus what outreach taught us."
excerpt: "A demo that answers questions about someone else's products is a weak argument. A demo that already knows the shop's own boots, sizes and delivery terms is a different conversation. Here is the pipeline that builds one in 1–2 minutes for about a cent."
image: /assets/images/posts/auto-demo-factory/og-card.png
---

*Valentyn Solomko · December 2026*

A Telegram shop owner does not care that an AI assistant "can answer
questions". They care whether it can answer *their* questions: is the
black pair available in 38, how long is the insole, do they ship cash on
delivery. A generic demo cannot show that. A demo built on the shop's own
catalog can.

So the sales motion for [Shop Concierge](/projects/shop_concierge/) starts
with a finished demo. Before anyone talks to the owner, a pipeline reads
the shop's public channel and builds a working assistant that knows its
products. This post is about that pipeline: the **Auto-Demo Factory**.

## The engine it builds on

The dialogue engine is the multi-tenant Go core of
[v2v](/portfolio/v2v-demo/): an HTTP engine, a Telegram bot, a web widget
and a Telegram Mini App behind Caddy. Two of its properties make a demo
factory cheap:

- **A tenant is a folder.** Each shop is `tenant.json` (name, greeting,
  quick prompts, manager contact, limits) and `kb_uk.md` (products, sizes,
  prices, delivery, payment, returns). A new folder is picked up by the
  running engine. No restart, no deploy.
- **The whole catalog fits in context.** A demo uses 15–30 products, a few
  thousand tokens. There is no retrieval layer to tune: the model sees the
  entire knowledge base, and the answer is checked against it before it is
  sent.

## The pipeline

### 1. Extract

The shop's public web page `t.me/s/<channel>` needs no Telegram account and
carries everything a buyer sees: posts with prices and sizes, the channel
description, pinned rules and the manager's handle. The extractor pages
back through the last 30–50 posts and writes one JSON file: channel
metadata, posts, detected UAH prices and candidate manager contacts.

### 2. Compile

`gpt-4.1-mini` in JSON mode turns that raw JSON into a tenant: a structured
product list (title, category, price, sizes, colours, availability, link to
the original post) and the shop's rules (Nova Poshta delivery, prepayment
or cash on delivery, exchanges, working hours). The compiler validates both
files against the tenant schema and writes them atomically (`tmp` +
`rename`), so the engine never reads a half-written shop.

One compilation takes about 1–2 minutes and costs $0.01–0.02.

### 3. Push and smoke-test

The tenant is pushed to the server and a smoke test talks to it through the
engine API, the same way the bot will:

1. the tenant resolves and greets with the shop's name;
2. a question about a real product gets its real price and sizes;
3. a delivery question gets the shop's actual terms;
4. an off-topic question does not get an invented answer;
5. an unknown shop is rejected rather than falling back to another one.

Only a tenant that passes gets a link: `t.me/<bot>?start=shop_<slug>` or
`/demo/?shop=<slug>` in the browser.

The tooling is two small Python scripts on the standard library (extract,
compile) and a shell smoke test. No third-party dependencies, nothing to keep updated.

## Guardrails: a demo must not become a bill

A personal demo is an open door to a paid model, so every demo tenant
carries hard limits:

| Limit | Value |
|---|---|
| Turns per user | 25 |
| Turns per day | 150 |
| Message length | 500 characters |
| Text-to-speech | off (text first, voice is opt-in) |
| Lifetime | `expires_at`, 14 days |

Answers are grounded in the catalog: the assistant does not invent sizes,
prices or stock. Asked for a 30% discount, the test shop's assistant
replies that discounts are up to the manager and names the manager's
handle. When a buyer confirms a product, size, Nova Poshta branch and
phone, the owner gets an order card in Telegram straight away.

With these limits a full demo session costs less than $0.02. Showing a
shop its own assistant costs a few cents in total.

## What outreach taught us

Two observations from the first batches of outreach, anonymised:

- **The category is real.** Ukrainian Telegram shops already run AI
  assistants with names and personas in production. One recipient replied
  within two minutes that they already have one. The question for a shop is
  no longer "do I need this" but "which one, and how good is it".
- **Links kill the first message.** First messages with zero links, split
  into two short steps, got live human replies within 1–2 minutes. Cold
  first messages that carried an external or bot link got no replies at
  all in the initial batches. The demo link belongs in the second message,
  after the person has answered.

## Try it

The public test shop *Sneakers Test UA* runs on a 12-product catalog:

- in Telegram: [@shop_concierge_ua_bot](https://t.me/shop_concierge_ua_bot?start=shop_test_sneakers)
- in the browser: [shop.pere.org.ua/demo](https://shop.pere.org.ua/demo/?shop=test_sneakers)

Ask whether Air Force 1 comes in size 42, try to bargain, or place a test
order. More about the product: [shop.pere.org.ua](https://shop.pere.org.ua/)
and the [overview on Telegraph](https://telegra.ph/Pomіchnik-dlya-Telegram-magazinu-247--vіdpovіdaye-po-vashomu-katalogu-і-prijmaye-zamovlennya-12-07)
(in Ukrainian). A demo on your own shop's products: [@val_solo](https://t.me/val_solo).
