---
layout: portfolio-item
title: "ai-sdlc-consultation — AI in the SDLC: Executive Consultation"
permalink: /portfolio/ai-sdlc-consultation/
image: /portfolio/assets/images/ai-sdlc-consultation/hero-0900x0530.png
---

## Overview

A live consultation for the CEO and CTO of a product company, December 2026: how to move an engineering team from "everyone has a coding assistant" to a process where AI works across the whole development cycle.

**Starting point:** 10 engineers, Node.js on the backend, React and Vue on the frontend, coding assistants in daily use and first experiments with spec-driven development.

---

## What was covered

| Topic | Questions answered |
|---|---|
| Agentic-first | What changes in the process, not just in the tools; what the team stops doing by hand; what must never be fully autonomous |
| SDLC | The cycle from idea to production; which artefacts are mandatory (specification, contracts, `AGENTS.md`, CI gates, tests); what copies from team to team as a template |
| Numbers | Where AI helps most, where it adds nothing or hurts, and how to measure it without fooling yourself: lead time, change failure rate, rework rate, cost per feature |
| Organisation | Which roles grow, how planning and estimates shift, who owns decisions, how junior engineers keep growing |
| Rollout | The first 90 days: one pilot team, baseline metrics, then scaling to the next teams |
| Risks | Test gaming, data and secret leaks, agent permissions; quality control that does not rely on trusting the model |

---

## Core recommendations

- **Specification and contracts first.** An agent given vague requirements builds the wrong thing faster.
- **Deterministic gates decide.** Types, linters, tests and security scans in CI, then a review by a different model and a human.
- **People approve what is hard to undo.** Production deploys, database schema, money and access rights.
- **Start with one pilot team** and measure rework, not lines of code.

---

## Stack

`AGENTS.md` · `Spec-Driven Development` · `OpenAPI` · `Zod` · `TypeScript` · `Node.js` · `React` · `Vue` · `Vitest` · `Playwright` · `CI gates` · `Multi-model PR review`
