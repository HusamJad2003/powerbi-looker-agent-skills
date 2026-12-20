---
name: looker-studio-bigquery-and-sheets
description: Looker Studio dashboards over Google Sheets, BigQuery extracts, blended sources & filter hygiene.
---

# looker-studio-bigquery-and-sheets *(v1.0.0 — Experimental)*

Looker Studio dashboards over Google Sheets, BigQuery extracts, blended sources & filter hygiene.

## Core Dual-Platform Rules (Microsoft ↔ Google)
Shared Power BI capacity limits: **`1 GB` compressed dataset / `8` scheduled refreshes/day** (scale via PPU/Fabric `F2-F2048`). Use **`.pbip`** for Git version control. On Google stack, route `>200K`-row datasets through **BigQuery** instead of raw Sheets.

## Official References & Siblings
- [playbook-and-videos.md](./references/playbook-and-videos.md)
- Ecosystem Index: [`../../docs/guides/OFFICE_ECOSYSTEM_INDEX.md`](../../docs/guides/OFFICE_ECOSYSTEM_INDEX.md)
