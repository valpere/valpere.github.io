---
layout: portfolio-item
title: "web-security-audit — Web App, SaaS and VPS Security Audit (Auth, RLS, Nginx, Hardening)"
permalink: /portfolio/web-security-audit/
image: /portfolio/assets/images/web-security-audit/hero-0900x0530.png
---

## Overview

A security audit of web applications, SaaS platforms, CRMs and dedicated servers before a launch, before scaling or after suspicious activity. Most production incidents come from predictable misconfigurations: exposed `.env` or `composer.json` files, missing RLS policies, weak webhook verification, absent security headers. The result is a prioritized report with evidence for each finding, ready configuration patches and hardening without downtime.

---

## Typical symptoms

- The site was built by several contractors or with AI, and nobody has checked access rules and server configuration as a whole.
- The owner is not sure whether a stranger could read other people's orders or download a backup from the server.
- Traffic spikes, spam through forms or warnings from the host.

---

## What gets checked

1. **Perimeter.** `.env`, `.git/`, `composer.json`, `package.json`, export and backup directories, `phpinfo.php`, admin paths.
2. **Authentication, roles and IDOR.** Object ID substitution, privilege escalation, signature checks on payment webhooks (Monobank, LiqPay, WayForPay, Stripe).
3. **Database.** RLS in Supabase or PostgreSQL, least privilege for the database user, parameterized SQL.
4. **Web server and network.** Nginx configuration, PHP and Node versions, security headers (HSTS, CSP, X-Frame-Options, X-Content-Type-Options), fail2ban, ufw, Cloudflare WAF.
5. **Backups and audit log.** Encryption, restricted access to backups, logging of critical actions and a restore scenario.

---

## Before and after

| Area | Typical state | After the fixes |
|---|---|---|
| Service files | `/composer.json` or export folders answer `200 OK` | Closed in Nginx (`403` / `404`) |
| Security headers | No HSTS, CSP or X-Frame-Options | A strict header set that does not break the site |
| Data isolation | Checked only in the frontend | Enforced in the backend and in database RLS |
| Payment callbacks | Accepted without signature or amount checks | Signature verification and idempotency |
| Forms and bots | Open POST without limits | Rate limits and Turnstile |

---

## Deliverables

1. A security audit report split into Critical / High / Medium / Info with reproduction steps.
2. Configuration fragments: Nginx blocks, security headers, RLS policies, `.htaccess`.
3. Code patches for IDOR, webhook validation and input sanitization.
4. A follow-up scan confirming the findings are closed.

---

## Patterns from practice

- `composer.json` and an export directory open to the public despite a `robots.txt` rule: `robots.txt` is a hint for crawlers, not access control.
- No HSTS, CSP or X-Frame-Options combined with `Cache-Control: private` on public pages.

Related: [site-security-cleanup](/portfolio/site-security-cleanup/) · [php-vulnerability-audit](/portfolio/php-vulnerability-audit/).

---

## Packages

- **External and Surface Audit** (1–2 days, $120–180): perimeter, exposed files, HTTP headers, SSL, public APIs and basic authorization.
- **Deep Code and Server Audit with Hardening** (3–5 days, $250–500): full Auth, RLS and IDOR audit, Nginx, PHP and Docker configuration, patches, WAF and backups.

---

## Stack

`OWASP` · `Nginx` · `Linux` · `PHP` · `Next.js` · `Go` · `Python` · `Supabase` · `PostgreSQL` · `SSL/TLS` · `WAF` · `Turnstile`
