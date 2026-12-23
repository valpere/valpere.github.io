---
layout: portfolio-item
title: "ai-app-rescue — AI-Generated and Vibe-Coded App Rescue, Audit and Production Hardening"
permalink: /portfolio/ai-app-rescue/
image: /portfolio/assets/images/ai-app-rescue/hero-0900x0530.png
---

## Overview

For an MVP built with Cursor, Claude Code, Lovable or Bolt that now hits bugs, security gaps or Docker and VPS chaos before launch. I step in as a backend and infrastructure engineer to audit, stabilize and harden the codebase: Supabase RLS and auth boundaries, leaked keys, bloated containers, verified backup and restore. You get a risk map, immediate critical fixes and a roadmap, without rewriting everything from scratch.

---

## Typical symptoms

- The project works in a demo but falls over with 10+ concurrent users, or the next edit in the AI chat breaks what worked before.
- Dozens of abandoned Docker containers on the VPS, the disk keeps filling up, and nobody knows which one serves production.
- Updating the code feels dangerous: no staging, and backups that have never been restored.
- Supabase or PostgreSQL tables readable and writable without RLS, or secret keys in the frontend bundle or Git history.

---

## What gets checked

1. **Code and API.** Inventory of repositories, dependencies and environment variables, secrets in Git, IDOR, missing role checks on server routes, unverified payment and CRM webhooks, connection leaks and uncontrolled retry loops.
2. **Data layer.** RLS policies and the `anon` / `authenticated` / `service_role` permissions, slow queries, missing indexes, migrations without rollback, separation of test and production data.
3. **Server.** Containers, volumes, images, ports and logs; consolidation into one `docker-compose.yml` with memory limits and log rotation; firewall, key-only SSH, Nginx rate limits, SSL and closed service files.
4. **Recovery.** Encrypted automatic backups of the database and media to external storage, and a restore drill on a clean environment with the recovery time recorded.

---

## Before and after

| Area | Typical AI prototype | After the rescue |
|---|---|---|
| Containers on the VPS | 20–70 scattered builds, unclear which are live | 1–4 managed services in one `docker-compose` |
| Disk and RAM | 85–95% taken by cache, old images and logs | 35–50%, with automatic cleanup and monitoring |
| Database and API | Keys in the repo or client, tables without RLS | Secrets in env or a vault, RLS on every table, rate limits |
| Backups | Local, or "probably working" | Daily external backups with a tested restore |
| Releases | Manual edits on production | Git branches, a staging check and a rollback in 2 minutes |

---

## Deliverables

1. A risk map (Critical / High / Medium / Low) pointing to specific files, tables and servers.
2. Pull requests or patches for the critical security and configuration fixes.
3. Updated `docker-compose.yml`, Nginx config and a backup and restore script with instructions.
4. A handover matrix: what the owner can keep changing with AI, and what is better left to an engineer.

---

## Patterns from practice

- **The 70-container effect.** Every feature generated in the chat was deployed as a separate service, so the site ran on a mix of old and new containers that ate the whole disk.
- **A visible `service_role`.** The frontend had full access to the user database because Supabase tables were open without RLS.

Related: [web-security-audit](/portfolio/web-security-audit/) · [audit of business processes](/audit/).

---

## Packages

- **Express Audit** (2 days, $150–200): a risk map for code, database, security and server, plus a fix plan.
- **Rescue Sprint** (3–5 days, $350–650): the audit, critical vulnerabilities closed, Docker and VPS consolidated, backups set up and a restore verified.
- **Full Production Hardening** (7–14 days, from $800): refactoring of bottlenecks, CI/CD, tests and monitoring.

---

## Stack

`Cursor` · `Claude Code` · `Lovable` · `Bolt` · `Supabase` · `Next.js` · `Docker` · `PostgreSQL` · `Nginx` · `Go` · `Python`
