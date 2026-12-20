---
name: looker-studio-bigquery-and-sheets
description: Looker Studio dashboards, BigQuery views/BI Engine, Connected Sheets, >200K-row scaling & blending.
---

# Looker Studio, BigQuery & Connected Sheets

Fast, low-cost Google BI dashboards combining **Looker Studio**, **partitioned BigQuery SQL views**, **BI Engine** acceleration, and **Connected Sheets** beyond the `200K`-row Sheet ceiling.

> **Parent:** [`powerbi-looker-orchestrator`](../powerbi-looker-orchestrator/SKILL.md)

## When to Use
- Building executive dashboards over GA4, Sheets, Cloud SQL, CSV/GCS, or BigQuery.
- Solving slow Looker Studio dashboards (`>200K` rows) via BigQuery partitioned/clustered views or scheduled **Extracts**.
- Fixing inaccurate joins (`Left Outer` Data Blends) and Arabic RTL report readability.

## Hard Guards
- **ALWAYS:** Route **`>200K`-row** sources through **BigQuery** (partition by `DATE`, cluster by `region`/`category`); pre-aggregate ratios in SQL (`SAFE_DIVIDE`); enforce strict filter hygiene and `max bytes billed` guardrails; mirror KPI/axis reading order for **RTL**.
- **NEVER:** Join huge raw tables live inside Looker Studio Data Blending (`5`-source ceiling!), ship dashboards referencing `SELECT *` on unpartitioned BigQuery tables, or sum pre-calculated percentages!

## Full Reference & Starter
- [playbook-and-videos.md](./references/playbook-and-videos.md)
- Starter: [`bigquery_looker_views.sql`](../../templates/bigquery_looker_views.sql)
