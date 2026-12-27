---
layout: portfolio-item
title: "keycrm-integration — KeyCRM Integration and Automation: Messengers, Marketplaces, Alerts and SLA"
permalink: /portfolio/keycrm-integration/
---

## Overview

Orders arrive from the website, Rozetka, Prom and messengers, while managers learn about them late, copy statuses by hand and cannot see which requests were left unanswered.

What I implement for KeyCRM:

1. **One order flow:** website, marketplaces (Rozetka, Prom) and messengers land in KeyCRM with no manual copying.
2. **Status sync:** a status change in one system is reflected in the others (website, warehouse, delivery service).
3. **Alerts beyond the built-in ones:** a service on KeyCRM webhooks and API sends the right events to the right person in Telegram.
4. **SLA control:** reminders and escalation when an order or request is not picked up in time; a daily summary for the owner.
5. **Reliable exchange:** a queue with retries, duplicate protection, an error log.

Result: no order gets lost between channels, and overdue ones are visible the same day.

---

## Who it is for

Online shops on KeyCRM with several sales channels and two or more managers.

## Packages (indicative)

- *One integration or alert flow (3–5 days):* one channel or one set of alerts and SLA rules.
- *Several channels with status sync (10–14 days):* marketplaces, messengers, two-way statuses, summaries.

## Typical symptoms

- A marketplace order was noticed hours later.
- The status in the CRM differs from the website or marketplace.
- Nobody can tell who did not reply to a customer, or when.

## Engineering checklist

1. Audit of channels, statuses, KeyCRM settings and API access.
2. Field and status mapping between the systems.
3. Webhook service with a queue, retries and duplicate protection.
4. Alert and SLA rules in Telegram.
5. Tests on real scenarios, deployment, instructions.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/keycrm-integration/keycrm-integration-flow-en-1-300x860.png)

## Artifacts

- The integration service with code and instructions.
- A table of status mapping and alert rules.

## Stack

`KeyCRM API` · `Webhooks` · `Go` · `Python` · `PostgreSQL` · `Telegram Bot API` · `Rozetka` · `Prom` · `Docker`
