---
layout: portfolio-item
title: "corporate-email-dns — Corporate Email and DNS Setup: MX, SPF, DKIM, DMARC, SMTP"
permalink: /portfolio/corporate-email-dns/
---

## Overview

Mail from your domain lands in spam or does not arrive, the site form sends no leads, and someone can send mail in your name.

What I set up:

1. **Mail on your domain:** Google Workspace, Zoho or your own server — mailboxes, aliases, forwarding.
2. **DNS records:** MX, SPF, DKIM, DMARC, and PTR for your own server.
3. **SMTP for the site and CRM:** order and form mail goes through an authenticated server.
4. **Delivery checks:** test messages, authentication headers, gradual DMARC tightening.

---

## Who it is for

Small businesses that need mail on their own domain or whose mail lands in spam.

## Packages (indicative)

- *DNS and authentication (1 day):* SPF, DKIM, DMARC, SMTP for the site.
- *Turnkey mail (2–3 days):* service, mailboxes, mail migration, instructions.

## Typical symptoms

- Customers find your mail in spam.
- Leads from the site do not arrive.
- Mail stopped working after a domain or hosting move.

## Engineering checklist

1. Inventory of the DNS zone and every mail sender.
2. Backup of the current records.
3. MX, SPF, DKIM, DMARC and SMTP.
4. Delivery tests and header checks.
5. Access handover and short instructions.

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/corporate-email-dns/corporate-email-dns-flow-en-1-300x860.png)

## Artifacts

- A before/after table of DNS records.
- Instructions for mailboxes and senders.

## Stack

`DNS` · `MX` · `SPF` · `DKIM` · `DMARC` · `SMTP` · `Google Workspace` · `Zoho Mail` · `Postfix` · `Cloudflare`
