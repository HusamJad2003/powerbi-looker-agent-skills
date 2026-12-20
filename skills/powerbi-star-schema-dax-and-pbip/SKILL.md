---
name: powerbi-star-schema-dax-and-pbip
description: Power BI Star Schema, DAX (CALCULATE, DIVIDE, SELECTEDVALUE), RLS, PBIP Git, 1 GB/8-refresh caps.
---

# Power BI Star Schema, DAX & PBIP

Enterprise semantic modeling in Power BI Desktop & Fabric: `1:*` Star Schema, explicit DAX measures, Row-Level Security (`RLS`), `.pbip` + `TMDL` Git workflows, and capacity planning.

> **Parent:** [`powerbi-looker-orchestrator`](../powerbi-looker-orchestrator/SKILL.md)

## When to Use
- Designing `Dim*`/`Fact*` Star Schemas, role-playing dates (`USERELATIONSHIP`), and gap-free Calendar tables.
- Writing DAX measures (`CALCULATE`, `DIVIDE`, `SUMX`, `SELECTEDVALUE`, Time Intelligence, `VAR/RETURN`).
- Configuring dynamic `RLS`, `PBIP` Git version control, Incremental Refresh, and Pro/PPU/Fabric scaling.

## Hard Guards
- **ALWAYS:** Disable `Auto date/time`, use **`1:*` single-direction** (`Dim → Fact`), organize measures in `_Measures`, wrap division in **`DIVIDE()`**, commit **`.pbip` (`TMDL`/`PBIR`)** to Git (never binary-only `.pbix`!).
- **NEVER:** Use bare `/` in KPIs, chain `Bi-directional` filters without cause, drag implicit raw Fact sums into visuals, or exceed **`1 GB`** Pro model size without Incremental Refresh / PPU / Fabric!

## Full Reference & Starter
- [playbook-and-videos.md](./references/playbook-and-videos.md)
- Starter: [`dax_enterprise_starter.dax`](../../templates/dax_enterprise_starter.dax)
