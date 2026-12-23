---
layout: portfolio-item
title: "proxmox-wireguard-infra — Dedicated Servers, Proxmox VE Virtualization & WireGuard Team Infrastructure"
permalink: /portfolio/proxmox-wireguard-infra/
image: /portfolio/assets/images/proxmox-wireguard-infra/hero-0900x0675.png
---

## Overview

Paying too much for dozens of separate cloud VDS instances or struggling with messy team remote access?

I architect and deploy dedicated Proxmox VE virtualization clusters: hardware sizing, Sysprep Windows/Linux VM templates, /28 IPv4 routing or isolated WireGuard VPN access, auto-start policies, and full firewall hardening—cutting monthly infrastructure costs by 40–60%.

What I deploy turnkey:

1. Hardware selection and virtualization: sizing an optimal dedicated server (CPU, RAM, NVMe RAID1 for the real load), Proxmox VE (KVM) installation and setup.
2. Mass VM deployment: a reference Windows Sysprep template (VirtIO drivers, unique SIDs) or Linux image, quick launch of 10–20+ independent virtual machines with autostart after a host reboot.
3. Network and secure access: routing separate public IPv4 addresses (a /28 subnet or additional IPs) or a closed NAT network reachable strictly through WireGuard VPN, RDP / RustDesk setup without extra confirmations from the management PCs.
4. Protection and handover: perimeter firewall, isolated Proxmox management, image backups and clear management instructions for the administrator.

Result: a ready, manageable infrastructure saving 40–60% on monthly server rent.

---

## Target audience (ICP)

Teams, affiliate and marketing agencies, finance and operations departments that need isolated virtual desktops (Windows / Linux VMs), a secure corporate VPN or a move to their own dedicated server instead of expensive cloud VDS.

---

## Packages (indicative)

- *Single VPS / WireGuard Setup (1–2 days / 3000–5000 UAH or $100–160):* VPS deployment, Docker / Nginx, secure WireGuard VPN, firewall and monitoring.
- *Proxmox VE + Fleet of VMs (2–4 days / 6000–12000 UAH or $200–400):* dedicated server selection (Hetzner and others), Proxmox VE installation, Sysprep template, deployment of 10–20 isolated Windows / Linux VMs, a `/28` network or WireGuard tunnel, autostart and access handover.

## Typical symptoms ("client pain")

- The company rents 10–20 separate Windows VPS at `$25–40/month` each and overpays many times over.
- Employees connect over RDP `3389` open to the whole internet (risk of ransomware and brute force).
- After a server reboot the virtual machines do not come up by themselves, or the network "falls over".

## Detailed engineering checklist of work

1. Resource sizing (RAM + vCPU + IOPS) and dedicated server selection (for example Hetzner AX / EX).
2. Proxmox VE installation, ZFS / LVM RAID1 setup, basic host hardening (SSH keys, firewall, fail2ban).
3. Network topology: routed `/28` or `vmbr` NAT + WireGuard VPN for the management PCs.
4. A golden image (Windows + VirtIO + Sysprep or Ubuntu cloud-init) → cloning 10–20 VMs.
5. Autostart order (`boot order`, `startup delay`), passwordless or quick access from allowed management PCs, `vzdump` backups.

## Before → After

| Measure | Separate cloud VPS | Own host on Proxmox VE |
| :--- | :--- | :--- |
| Monthly bill for 14 Windows VMs | 350–550 EUR/month | 100–150 EUR/month (60%+ savings) |
| RDP security | Port `3389` often open | Access only through WireGuard / IP whitelist |
| Recovery after a restart | Manual start, network failure | VMs autostart in order within 1–2 minutes |

## Architecture diagram

![Architecture diagram](/portfolio/assets/images/proxmox-wireguard-infra/proxmox-wireguard-infra-flow-en-1-460x409.png)

## Artifacts for the client (Deliverables)

- A ready Proxmox cluster with deployed VMs, a verified restart and remote access.
- An infrastructure passport (IP map, credentials, instructions for cloning a new VM in 2 minutes).

## Stack

`Proxmox VE` · `Linux` · `Windows VM` · `WireGuard VPN` · `Dedicated Server` · `Hetzner` · `Docker` · `KVM` · `RDP` · `Nginx` · `Sysprep`
