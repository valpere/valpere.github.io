---
layout: portfolio-item
title: "web-security-audit — Web App, SaaS & VPS Security Audit (Auth, RLS, Nginx, Hardening)"
permalink: /portfolio/web-security-audit/
image: /portfolio/assets/images/web-security-audit/hero-0900x0530.png
---

## Overview

Shipping a SaaS product or scaling an e-commerce store on your own VPS? Most production incidents come from predictable misconfigurations: exposed .env or composer.json files, missing RLS policies, weak webhook verification, or absent security headers.

I run focused security audits across Next.js, PHP, Go/Python backends, PostgreSQL/Supabase, and Nginx—delivering reproducible findings, severity-ranked remediation, and clean server hardening without downtime.

What I check and close:

1. Access and authorization: data isolation between users and companies (IDOR, Supabase RLS, administrator roles), protection of forms, tokens and payment callbacks.
2. Server and web stack configuration: service files and directories open to the outside (`.env`, `composer.json`, backups, admin panels, `.git`), Nginx or Apache settings, PHP-FPM, firewall, access rights on the VPS.
3. HTTP headers and transport: SSL/TLS, HSTS, Content-Security-Policy, X-Frame-Options, protection against bots, scraping and password brute force (WAF / Turnstile / rate limiting).
4. Backups: a check that backups are really intact and a scenario for fast recovery of the server and database without downtime for the working site.

Result: a prioritized report with evidence for every vulnerability (critical, high, medium), ready configuration patches and holes closed quickly.

---

## Target audience (ICP)

Owners of SaaS products, online stores, educational platforms and businesses with client data on their own VPS or in the cloud.

---

## Packages (indicative)

- *External & Surface Audit (1–2 days / 4000–6000 UAH or $120–180):* perimeter, exposed files, HTTP headers, SSL, public APIs and basic authorization.
- *Deep Code + Server Audit & Hardening (3–5 days / 8000–16000 UAH or $250–500):* a full Auth, RLS and IDOR audit, Nginx, PHP and Docker configuration, patches, WAF and backup setup.

---

## Typical symptoms ("client pain")

- The site was built by different contractors or with AI, and nobody checked access rules and server configuration as a whole.
- The client is not sure whether a stranger could read other people's orders or documents or download a backup from the server.
- Periodic load spikes, spam through forms or warnings from the host.

---

## Detailed engineering checklist of work

1. **Perimeter and exposed resources:** `.env`, `.git/`, `composer.json`, `package.json`, `/assets/export/`, `/backup/`, `/phpinfo.php`, admin paths.
2. **Authentication, roles and IDOR:** object ID substitution tests, privilege escalation, signature checks on payment webhooks (Monobank / LiqPay / WayForPay / Stripe).
3. **Database protection:** RLS in Supabase or PostgreSQL, least privilege for the database user, parameterized SQL.
4. **Web server and network:** audit of `nginx.conf`, PHP and Node versions, headers (`HSTS`, `CSP`, `X-Frame-Options`, `X-Content-Type-Options`), `fail2ban` / `ufw` / Cloudflare WAF.
5. **Backups and audit log:** encryption, isolated access to backups, logging of critical actions.

---

## Before → After

| Check | Typical state before the audit | State after the fixes |
| :--- | :--- | :--- |
| Service files | `/composer.json` or `/assets/export/` answer `200 OK` | Closed in Nginx (`403` / `404`) |
| Security headers | Absent (no `HSTS`, `CSP`, `X-Frame-Options`) | A strict header set that does not break the site |
| Data isolation (IDOR / RLS) | Checked only in the frontend | Strict permission checks in the backend and database RLS |
| Payment callbacks | Accepted without signature or amount checks | HMAC / ECDSA signature verification and idempotency |
| Forms and bot traffic | Open POST without limits | Nginx / Redis rate limits and Turnstile / Cognitive Gate |

---

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/web-security-audit/web-security-audit-flow-en-1-1120x370.png)

## Artifacts for the client (Deliverables)

1. **A security audit report** split into Critical / High / Medium / Info with reproduction steps.
2. **Ready configuration fragments** (Nginx blocks, security headers, RLS policies, `.htaccess`).
3. **Code patches** to close IDOR, validate webhooks and sanitize input.
4. **A control scan after the fixes** (confirmation that every hole found is closed).

---

## Typical real findings (anonymized patterns)

- `composer.json` (`HTTP 200`) and the export directory `/assets/export/` (`HTTP 200`) open to the outside despite a ban in `robots.txt` (`robots.txt` is not access control, only an instruction for search robots).
- No `HSTS`, `CSP` or `X-Frame-Options`, combined with `Cache-Control: private` on public pages.

---

## Stack

`Security Audit` · `OWASP` · `Nginx` · `Linux` · `PHP` · `Next.js` · `Supabase` · `PostgreSQL` · `SSL` · `WAF` · `Turnstile`
