---
name: powerbi-star-schema-dax-and-pbip
description: Star Schema modeling, DAX measures (CALCULATE/DIVIDE/SELECTEDVALUE), PBIP Git mode & 1 GB/8-refresh caps.
---

# powerbi-star-schema-dax-and-pbip *(v1.0.0 — Experimental)*

Star Schema modeling, DAX measures (CALCULATE/DIVIDE/SELECTEDVALUE), PBIP Git mode & 1 GB/8-refresh caps.

## Core Dual-Platform Rules (Microsoft ↔ Google)
Shared Power BI capacity limits: **`1 GB` compressed dataset / `8` scheduled refreshes/day** (scale via PPU/Fabric `F2-F2048`). Use **`.pbip`** for Git version control. On Google stack, route `>200K`-row datasets through **BigQuery** instead of raw Sheets.

## Official References & Siblings
- [playbook-and-videos.md](./references/playbook-and-videos.md)
- Ecosystem Index: [`../../docs/guides/OFFICE_ECOSYSTEM_INDEX.md`](../../docs/guides/OFFICE_ECOSYSTEM_INDEX.md)
