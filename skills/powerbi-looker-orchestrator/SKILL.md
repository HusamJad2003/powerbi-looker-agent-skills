---
name: powerbi-looker-orchestrator
description: Router for Microsoft Power BI / Fabric and Google Looker Studio / BigQuery / Connected Sheets.
---

# powerbi-looker-orchestrator *(v1.1.0 — Experimental)*

Dual-platform BI router for Microsoft Power BI / Fabric (`Star Schema`, `DAX`, `PBIP`) and Google Looker Studio / BigQuery / Connected Sheets.

> **Ecosystem:** [`OFFICE_ECOSYSTEM_INDEX.md`](../../docs/guides/OFFICE_ECOSYSTEM_INDEX.md)

## STOP & ASK — 6-Dim Discovery Gate
Before modeling tables, writing DAX/SQL, or choosing a BI tier, ask the user:
1. **Primary Stack:** Power BI / Microsoft Fabric, Google Looker Studio + BigQuery, or Dual-Platform?
2. **Data Volume & Refresh:** `<1 GB` / `<=8` daily refreshes (Pro) vs PPU/Fabric `F2–F2048` vs `>200K`-row Google source needing BigQuery?
3. **Source Systems:** SQL/Fabric Lakehouse, Excel/SharePoint, Google Sheets, GA4, ERP CSV exports, or API?
4. **Governance & Security:** Viewer licensing, Row-Level Security (`RLS`), workspace promotion (`PBIP` Git)?
5. **Language & Direction:** English LTR, Arabic RTL (canvas mirroring + BiDi units), or Bilingual?
6. **Target Output:** Interactive executive dashboard, paginated PDF export, embedded report, or reusable template?

## Routing Table
- Power BI Star Schema, DAX measures, Time Intelligence, RLS, PBIP Git → [`powerbi-star-schema-dax-and-pbip`](../powerbi-star-schema-dax-and-pbip/SKILL.md)
- Looker Studio, BigQuery views, BI Engine, Connected Sheets, blends → [`looker-studio-bigquery-and-sheets`](../looker-studio-bigquery-and-sheets/SKILL.md)

## Hard Guards
- **ALWAYS:** Shared Pro cap **`1 GB` model / `8` scheduled refreshes/day**; store Power BI projects in **`.pbip`** (`TMDL`) for Git; route Google sources **`>200K` rows** through **BigQuery** partitioned views!
- **NEVER:** Build BI dashboards on wide flat tables with `Bi-directional` joins, leave `Auto date/time` enabled, or connect raw 500K-row Google Sheets directly to Looker Studio!

## Full Reference & Templates
- [playbook-and-videos.md](./references/playbook-and-videos.md)
- Starters: [`dax_enterprise_starter.dax`](../../templates/dax_enterprise_starter.dax) · [`bigquery_looker_views.sql`](../../templates/bigquery_looker_views.sql)
