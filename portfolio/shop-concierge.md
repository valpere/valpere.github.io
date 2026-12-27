---
layout: portfolio-item
title: "shop-concierge — AI Sales Assistant for Messengers: Catalog Answers and Order Taking"
permalink: /portfolio/shop-concierge/
image: /projects/assets/images/shop_concierge/og-card.png
---

## Overview

Shops on Telegram or Instagram lose orders on routine questions ("how much?", "do you have size 42?", "what is the insole length?", "how do you ship?"): while the manager is silent, the buyer goes to a competitor. A button bot does not understand free text and cannot hold a conversation.

**Shop Concierge** is an AI assistant for shops and service businesses, built on one product base:

1. **24/7 answers strictly from the catalog:** replies in Ukrainian in 2–4 seconds with real prices, sizes, colors and delivery terms only; each answer is checked against the catalog before it is sent.
2. **Order taking inside the chat:** collects model, size or color, city, Nova Poshta branch, phone and payment method, then sends the owner a ready order card in Telegram.
3. **Text and voice messages:** the buyer types or dictates; voice replies are optional.
4. **Handoff to a manager:** haggling, complaints and unusual requests go to a person instead of getting a made-up answer.
5. **Three entry points, one catalog:** Telegram bot, Telegram Mini App and a web widget (including buyers coming from Instagram or TikTok).
6. **Auto-Demo Factory:** a personal demo on your shop's products, built from its public Telegram channel within hours.

---

## Live demo

- [Web demo in the browser](https://shop.pere.org.ua/demo/?shop=test_sneakers) (test shop *Sneakers Test UA*, in Ukrainian)
- [Telegram bot](https://t.me/shop_concierge_ua_bot?start=shop_test_sneakers)
- [Service website](https://shop.pere.org.ua/)
- [How the product works](/projects/shop_concierge/)
- [How demos are built: Auto-Demo Factory](/blog/2026/12/08/auto-demo-factory/)

## Who it is for

Online shops on Telegram, Instagram, Prom, Horoshop or OpenCart; service businesses with price lists and orders kept in Google Sheets or a CRM.

## Connected for your project

- Orders written to Google Sheets or a CRM (KeyCRM, SalesDrive, KeepinCRM).
- Catalog sync from Google Sheets or a YML/XML feed (Horoshop, Prom, OpenCart).
- Extra channels: Instagram, Viber, WhatsApp.

## Packages (indicative)

- *Stage 1 MVP (7–10 days):* assistant in 1–2 channels (Telegram, web), knowledge base of products and past dialogs, orders written to Google Sheets or a CRM, hard cases handed to a manager.
- *Full Multi-Channel / Self-Hosted (14–21 days):* deployment on your VPS, extra channels, YML/XML feed auto-sync, product photo analysis and improvement on new dialogs.

## Typical symptoms

- 80% of direct messages repeat, and managers cannot keep up in the evenings and on weekends.
- Data is retyped from chats into a spreadsheet or CRM, so article numbers and prices get mistakes.
- A generic AI bot invents discounts or sizes instead of sticking to the price list.

## Engineering checklist

1. Audit of past dialogs, the price list or catalog, and the target spreadsheet or CRM structure.
2. Knowledge base and answer check against the price list: tone from the dialogs, prices and stock strictly from the catalog.
3. Channels (Telegram Bot API, web widget or Mini App, optionally Instagram / Viber / WhatsApp) and handoff to a manager.
4. Dialog data written to the spreadsheet or CRM, with incomplete fields marked, never guessed.
5. Tests on real scenarios, Docker deployment on a VPS, code and instructions handed over.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/shop-concierge/shop-concierge-flow-en-1-950x765.png)

## Artifacts

- A configured bot and web widget with your shop's knowledge base and products.
- Orders delivered where agreed (Telegram, Google Sheets or CRM), code and instructions.

## Stack

`Go` · `Python` · `Telegram Bot API` · `Telegram Mini Apps` · `Web Widget` · `OpenAI API` · `Gemini API` · `Google Sheets` · `YML/XML` · `KeyCRM / SalesDrive` · `Docker`
