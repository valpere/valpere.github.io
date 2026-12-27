---
layout: portfolio-item
title: "site-crash-recovery — Emergency Site Recovery After a Crash or Update (WordPress / OpenCart / VPS)"
permalink: /portfolio/site-crash-recovery/
---

## Overview

The site shows a white screen or a 500 error after a PHP, plugin or module update, the admin panel does not open, orders do not go through.

How I recover it:

1. **A copy first** of the current files and database, so nothing is lost.
2. **Diagnosis from logs:** PHP, web server, database, disk space, certificate.
3. **Back online:** rollback or fix of the incompatible plugin, module or code.
4. **The cause, not only the symptom:** an explanation of what broke and why.
5. **So it does not repeat:** scheduled backups and uptime monitoring.

Was the site hacked or infected? That is [website cleanup and protection](/portfolio/site-security-cleanup/).

---

## Who it is for

Site and shop owners who lose orders while the site is down.

## Packages (indicative)

- *Emergency recovery (1 day):* the site back online and the cause explained.
- *Recovery and prevention (2–3 days):* updates tested on a copy, backups, monitoring.

## Typical symptoms

- White screen or 500 error after an update.
- The admin panel does not open.
- The host changed the PHP version and everything broke.

## Engineering checklist

1. Access and a copy of the current state.
2. Log analysis and error reproduction.
3. Fix or rollback.
4. Check of the main scenarios: catalog, cart, forms, admin.
5. Backups, monitoring, report.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/site-crash-recovery/site-crash-recovery-flow-en-1-300x860.png)

## Artifacts

- A backup taken before the work.
- A short report on the cause and the changes.

## Stack

`WordPress` · `OpenCart` · `PHP` · `MySQL` · `nginx` · `Apache` · `Linux VPS` · `Backups` · `Monitoring`
