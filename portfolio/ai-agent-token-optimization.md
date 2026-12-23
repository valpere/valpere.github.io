---
layout: portfolio-item
title: "ai-agent-token-optimization — AI Agent Cost and Token Optimization (Claude, OpenAI, n8n, MCP)"
permalink: /portfolio/ai-agent-token-optimization/
image: /portfolio/assets/images/ai-agent-token-optimization/hero-0900x0530.png
---

## Overview

For AI agents that burn through Claude or OpenAI quotas, or take minutes on simple tasks. Most multi-agent setups waste 70–80% of tokens re-reading raw chat logs and asking a model to do deterministic work: parsing, validation, deduplication, status routing. I refactor n8n, MCP and custom Go or Python pipelines to cut token usage and latency by 3–5x, with structured handoffs, prompt caching, model tiering and checks in code, without losing output quality.

---

## Typical symptoms

- A simple task takes agents hours or days and piles up hundreds of context comments.
- Claude or ChatGPT subscriptions hit rate limits in the middle of the working day.
- The orchestrator calls the most expensive model on every small step, with the full prompt and no caching.
- Agents break the output format because validation lives in the prompt instead of the code.

---

## What gets changed

1. **Cost profile.** One full task run broken down by step: system prompt, history, tool results, retries.
2. **Deterministic work moves to code.** Parsing, arithmetic, business rules, deduplication and database or CRM calls run as scripts in milliseconds for zero tokens.
3. **Compact handoff.** Agents pass a short state (`goal`, `verified_facts`, `open_questions`, `diff`) instead of the raw conversation.
4. **Model tiering and prompt caching.** Light models for classification, extraction and summaries; top models only for architecture decisions and the final synthesis.
5. **Guardrails.** An iteration limit, a budget cap per task and a fallback model when a quota runs out.

---

## Before and after

| Measure | Before | After |
|---|---|---|
| Context per step | 40,000–120,000 tokens (the whole thread) | 3,000–12,000 tokens (structured state) |
| Routine checks | Done by an expensive model | Code, under 50 ms, zero tokens |
| Model per step | The top model everywhere | 75% light model or code, 25% top model |
| Token spend | 100% | 65–80% lower |
| Hitting rate limits | Daily at peak | Rare, with automatic fallback |

---

## Deliverables

1. A token profile for every step of the current pipeline.
2. A simplified architecture: which steps moved to code and which to a light model.
3. Scripts, MCP endpoints or updated n8n workflows with strict JSON schemas.
4. A playbook for working within subscriptions and passing context between chats.

---

## Patterns from practice

- **1,300 comments on one task.** Agents passed the whole GitHub thread to each other on every iteration, so 90% of tokens went on re-reading old replies.
- **A model instead of `if/else`.** An expensive model spent seconds and money checking a date format or the presence of a tag, which takes five lines of code.

Related: [llm-gateway-agents](/portfolio/llm-gateway-agents/) · [n8n-llm-orchestrator](/portfolio/n8n-llm-orchestrator/).

---

## Packages

- **Token and Workflow Audit** (2 days, $150): cost analysis, bloated steps found and a plan to cut tokens 3–5x.
- **Pipeline Refactoring** (3–5 days, $300–550): routine moved to code, compact state and model routing set up.

---

## Stack

`Claude` · `OpenAI` · `MCP` · `n8n` · `Go` · `Python` · `Prompt Caching` · `Structured Outputs` · `RAG`
