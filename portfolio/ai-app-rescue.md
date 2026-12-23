---
layout: portfolio-item
title: "ai-app-rescue — AI-Generated & Vibe-Coded App Rescue, Audit, and Production Hardening"
permalink: /portfolio/ai-app-rescue/
image: /portfolio/assets/images/ai-app-rescue/hero-0900x0530.png
---

## Overview

Built an MVP with Cursor, Claude Code, Lovable, or Bolt—and now hitting bugs, security gaps, or Docker/VPS chaos before launch?

I step in as a senior backend & infrastructure engineer to audit, stabilize, and harden AI-generated codebases for production: locking down Supabase RLS and auth boundaries, removing leaked keys, consolidating bloated containers, and setting up verified backup-and-restore pipelines.

You get a clear risk map, immediate critical fixes, and a pragmatic roadmap—without rewriting everything from scratch.

What I do during the rescue and audit:

1. Architecture and code audit: I find duplicated logic, endless loops, state errors, N+1 database queries and dead endpoints.
2. Data and access security: I check Supabase Row Level Security (RLS), user roles, leaked API keys (`service_role` in the client bundle), JWT and sessions, payment webhooks and the admin panel.
3. Infrastructure and VPS: I remove surplus builds and containers (Docker Compose consolidation, disk and memory cleanup), set up Nginx, SSL, monitoring, automatic backups and a real restore test from zero.
4. A clear handover plan: what was fixed at once and what moved to the next stages, with a clear split between what the owner can maintain alone and where an engineer is needed.

Result: a stable, protected system with verified backups, ready for real load.

---

## Target audience (ICP)

SaaS, EdTech and e-commerce founders and non-programmer business owners who built a working prototype with AI tools and ran into bugs, security holes, slowness or chaos on the VPS.

---

## Packages (indicative)

- *Express Audit (2 days / 6000 UAH or $150–200):* a risk map for code, database, security and server, plus a fix plan.
- *Rescue Sprint (3–5 days / 12000–22000 UAH or $350–650):* the audit, critical vulnerabilities closed, Docker and VPS consolidated, backups set up and a restore verified.
- *Full Production Hardening (7–14 days / from 27000 UAH or $800+):* full refactoring of bottlenecks, CI/CD, tests, monitoring.

---

## Typical symptoms ("client pain")

- The project "works in the demo" but falls over with 10+ concurrent users, or the next edit in the AI chat breaks earlier functionality.
- Dozens of abandoned Docker containers have piled up on the VPS, disk space is melting away, and nobody knows which container serves production.
- The client is afraid to update the code: there is no test stand, and backups exist "on paper" and have never been checked with a real restore.
- Supabase or PostgreSQL tables are open for reading and writing without RLS, or secret keys ended up in the frontend or Git history.

---

## Detailed engineering checklist of work

1. **Code and API layer:**
   - Inventory of repositories, dependencies and environment variables (`.env`), a check for secrets leaked into Git.
   - Search for IDOR, missing role checks on server routes, unvalidated payment and CRM webhooks.
   - Removal of duplicated database clients, connection leaks and uncontrolled retry loops.
2. **Data and database layer (Supabase / PostgreSQL / MySQL):**
   - A full audit of **RLS (Row Level Security)** policies and `anon` / `authenticated` / `service_role` permissions.
   - Search for slow queries, missing indexes and migrations without rollback.
   - A check that test and production data are isolated.
3. **Infrastructure and VPS layer:**
   - Inventory of `docker ps -a`, volumes, images, ports (`ss -tulpn`) and logs (`journalctl`, `nginx`).
   - Consolidation of bloated builds into a clean `docker-compose.yml`, memory limits (`mem_limit`), log rotation.
   - `ufw` / firewall, passwordless SSH, Nginx (rate limits, SSL, closed service files).
4. **Reliability and disaster recovery:**
   - Automatic dump of the database and media to external storage (S3 / R2 / Backblaze) with encryption.
   - **Mandatory restore drill:** the system is brought up from a backup in a clean environment and the recovery time is recorded (RTO / RPO).

---

## Before → After (typical metrics)

| Metric | Before the audit (typical AI prototype) | After the rescue |
| :--- | :--- | :--- |
| Containers on the VPS | 20–70 scattered builds, unclear which are live | 1–4 managed services in a single `docker-compose` |
| VPS disk and RAM | 85–95% taken by cache, old images and logs | 35–50% load, automatic cleanup and monitoring |
| Database and API security | Keys in the repo or client, tables without RLS | Secrets in env or a vault, 100% RLS coverage, rate limits |
| Backups | Local, or "probably working" | Daily external backups with a tested restore |
| Deploying changes | Manual edits on production, afraid of breaking everything | Git branches, a staging check and a rollback in 2 minutes |

---

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/ai-app-rescue/ai-app-rescue-flow-en-1-1350x460.png)

## Artifacts for the client (Deliverables)

1. **A risk map (Critical / High / Medium / Low)** with links to specific files, tables and servers.
2. **Pull requests or patches** for the critical security and configuration fixes.
3. **An updated `docker-compose.yml`, Nginx config and backup and restore script** with run instructions.
4. **A handover matrix:** what the owner can do alone with AI, and what is better not touched without an engineer.

---

## Typical real findings (anonymized patterns)

- *"The 70-container effect":* every new feature generated in the chat was deployed as a separate service, so the site ran on a mix of old and new containers that ate the whole VPS disk.
- *"A visible `service_role`":* the frontend application had full access to the entire user database through open Supabase rules without RLS.

---

## Stack

`Cursor` · `Claude Code` · `Lovable` · `Bolt` · `Supabase` · `Next.js` · `Docker` · `PostgreSQL` · `Nginx` · `Go` · `Python` · `Security Audit`
