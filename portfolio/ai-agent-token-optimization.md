---
layout: portfolio-item
title: "ai-agent-token-optimization — AI Agent Cost & Token Optimization (Claude, OpenAI, n8n, MCP Pipelines)"
permalink: /portfolio/ai-agent-token-optimization/
image: /portfolio/assets/images/ai-agent-token-optimization/hero-0900x0530.png
---

## Overview

Are your AI agents burning through Claude/OpenAI quotas or taking minutes to finish simple tasks?

Most multi-agent setups waste 70–80% of tokens re-reading raw chat logs and asking LLMs to do deterministic work (parsing, validation, deduplication, status routing).

I refactor n8n, MCP, and custom Go/Python AI pipelines to cut token usage and latency by 3–5x—combining structured handoffs, prompt caching, model tiering, and deterministic code guards without losing output quality.

What I optimize:

1. Process decomposition: I separate tasks that really need an LLM from routine (parsing, JSON schema checks, deduplication, filtering, status updates), which moves into fast ordinary code with no token cost.
2. Context and state compression: I replace resending the full dialogue history and hundreds of comments with a compact structured state (a JSON summary, a short handoff contract) and cached system prompts.
3. Model routing: light fast models take the routine and flagship models only the hard decisions, within existing subscriptions or at the minimum API price.
4. Cost and reliability control: token counters, hard limits per step, deterministic validation of results and Telegram alerts on failures.

Result: token spend and execution time cut 3–5x with no loss of quality.

---

## Target audience (ICP)

Teams and business owners whose AI workflows or multi-agent systems keep hitting subscription limits (ChatGPT Pro, Claude Pro / Max), burn the API budget or take 10–30 minutes on simple tasks.

---

## Packages (indicative)

- *Token & Workflow Audit (2 days / 4500–6000 UAH or $150):* cost analysis, bloated steps found and a ready plan to cut tokens 3–5x.
- *Pipeline Refactoring (3–5 days / 9000–18000 UAH or $300–550):* routine moved into deterministic code, compact state and model routing set up.

---

## Typical symptoms ("client pain")

- Agents take hours or days on a simple task and pile up hundreds or thousands of context comments.
- Claude or ChatGPT subscriptions keep hitting rate limits in the middle of the working day.
- The orchestrator or n8n calls the most expensive model on every small step, with the full prompt and no caching.
- Agents "hallucinate" or break the response format because validation lives in the prompt instead of the code.

---

## Detailed engineering checklist of work

1. **Cost profiling:** one full task run broken down by step (input and output tokens spent on the system prompt, history, tool results, retries).
2. **Deterministic logic moves to code:** regular expressions, HTML and JSON parsing, arithmetic, business rule checks, deduplication and database or CRM work run as scripts in milliseconds for `0` tokens.
3. **A compact handoff contract:** agents pass only a short state (`goal`, `verified_facts`, `open_questions`, `diff`) instead of the raw conversation log.
4. **Model tiering and prompt caching:** light models (Haiku / Flash / Mini) for classification, extraction and summaries; top models (Sonnet / Opus / o-series) only for architecture decisions and the final synthesis.
5. **Guardrails:** an agent iteration limit, a budget cap per task, a fallback model when a quota runs out.

---

## Before → After

| Measure | Before optimization | After refactoring |
| :--- | :--- | :--- |
| Context per step | 40,000–120,000 tokens (the whole thread) | 3,000–12,000 tokens (structured state) |
| Routine checks (parsing, validation) | Done by an expensive LLM | Deterministic code in `< 50 ms` (`0` tokens) |
| Model across all stages | 100% flagship model | 75% light model or code, 25% flagship |
| Average token spend and cost | Baseline (`100%`) | **-65% .. -80%** (3–5x cheaper) |
| Risk of hitting the limit | Daily at peak | Minimal, with automatic fallback |

---

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/ai-agent-token-optimization/ai-agent-token-optimization-flow-en-1-1020x1010.png)

## Artifacts for the client (Deliverables)

1. **A token profiling table** for every step of the current pipeline.
2. **A simplified architecture diagram** (which steps moved to code and which to a light model).
3. **Ready scripts, MCP endpoints or updated n8n workflows** with strict JSON schemas.
4. **A playbook for economical work with subscriptions** (rules for passing context between chats without losing quality).

---

## Typical real findings (anonymized patterns)

- *"1,300 comments on one task":* agents sent each other the whole GitHub thread history on every iteration, so 90% of tokens burned on re-reading old replies.
- *"An LLM instead of `if/else`":* an expensive model spent seconds and money checking a date format or the presence of a tag, which five lines of code solve.

---

## Stack

`LLM` · `Claude` · `OpenAI` · `MCP` · `n8n` · `Python` · `Go` · `Prompt Caching` · `Structured Outputs` · `RAG`
