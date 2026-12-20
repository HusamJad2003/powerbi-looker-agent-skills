# Microsoft Power BI & Google Looker Studio — Agent Skills (`v1.1.0` Experimental)

> **Dual-Platform Standalone Repo (`v1.1.0` — Experimental / Preview):** Built to work seamlessly across **BOTH Microsoft 365 AND Google Workspace** — distilled from **`129` verified YouTube videos (`91` EN / `38` AR)** via `YouTube Data API v3` (metadata & chapters only). Mark Experimental pending user project QA.

## What's New in `v1.1.0`
- **6-Dim Discovery Gate (`STOP & ASK`)** inside `powerbi-looker-orchestrator` before modeling data, writing DAX/SQL, or sizing capacity.
- Deepened dual-platform `references/` (`18,300 B` total across 3 skills): Power BI↔Looker Studio parity, **`1 GB` / `8`-refresh** Pro caps vs PPU/Fabric, **`.pbip` + `TMDL`** Git workflows, BigQuery `>200K`-row scaling, Arabic RTL & troubleshooting matrices.
- **2 production starter templates** under `templates/` (zero hardcoded secrets!).

## Skills (`3`)
| # | Skill | Purpose |
| :-: | :--- | :--- |
| 1 | [`powerbi-looker-orchestrator`](skills/powerbi-looker-orchestrator/SKILL.md) | 6-Dim intake gate + router for Power BI / Fabric and Looker Studio / BigQuery / Connected Sheets. |
| 2 | [`powerbi-star-schema-dax-and-pbip`](skills/powerbi-star-schema-dax-and-pbip/SKILL.md) | Star Schema modeling, explicit DAX, RLS, PBIP Git mode & `1 GB`/`8`-refresh caps. |
| 3 | [`looker-studio-bigquery-and-sheets`](skills/looker-studio-bigquery-and-sheets/SKILL.md) | Looker Studio dashboards over BigQuery views, BI Engine, Connected Sheets & blends. |

## Starter Templates (`templates/`)
| File | Language | Purpose |
| :--- | :--- | :--- |
| [`templates/dax_enterprise_starter.dax`](templates/dax_enterprise_starter.dax) | DAX | **19** production measures: Core, YTD/LY/PYTD/YoY%/MoM%/Rolling 3M, `USERELATIONSHIP`, `SELECTEDVALUE` switcher & RLS pattern. |
| [`templates/bigquery_looker_views.sql`](templates/bigquery_looker_views.sql) | BigQuery SQL | Partitioned & clustered fact DDL, exec KPI view, YoY trend view (`LAG`), and authorized-viewer RLS view. |

## Connected 12-Repo Office Ecosystem
See [`docs/guides/OFFICE_ECOSYSTEM_INDEX.md`](docs/guides/OFFICE_ECOSYSTEM_INDEX.md) — links to **Excel/Sheets (`28`)**, **PowerPoint/Slides (`27`)**, **Access/SharePoint (`12`)**, plus all 9 standalone dual-platform repos.

## Install (`-Lean`)
```powershell
git clone https://github.com/HusamJad2003/powerbi-looker-agent-skills.git
cd powerbi-looker-agent-skills
.\scripts\install-skills.ps1 -Lean -Force
```

## Guide PDF (EN + AR RTL)
- [`docs/powerbi-looker-agent-skills_Guide.pdf`](docs/powerbi-looker-agent-skills_Guide.pdf) — Bilingual `v1.1.0` EN + native Arabic RTL executive guide (limits, parity matrix, templates & top verified videos).

## Research Catalog
- [`data/research_catalogs/powerbi-looker-agent-skills_youtube_catalog.csv`](data/research_catalogs/powerbi-looker-agent-skills_youtube_catalog.csv) (`129` videos)

MIT License © 2026 **Husam Jad** · `husam.jad@outlook.com`
