# Microsoft Power BI & Google Looker Studio — Agent Skills (`v1.0.0` Experimental)

> **Dual-Platform Standalone Repo (`v1.0.0` — Experimental / Preview):** Built to work seamlessly across **BOTH Microsoft 365 AND Google Workspace** — distilled from **`129` verified YouTube videos (`91` EN / `38` AR)** via `YouTube Data API v3` (metadata & chapters only).

## Skills (`3`)
| # | Skill | Purpose |
| :-: | :--- | :--- |
| 1 | [`powerbi-looker-orchestrator`](skills/powerbi-looker-orchestrator/SKILL.md) | Router for Microsoft Power BI / Fabric and Google Looker Studio / BigQuery / Connected Sheets. |
| 2 | [`powerbi-star-schema-dax-and-pbip`](skills/powerbi-star-schema-dax-and-pbip/SKILL.md) | Star Schema modeling, DAX measures (CALCULATE/DIVIDE/SELECTEDVALUE), PBIP Git mode & 1 GB/8-refresh caps. |
| 3 | [`looker-studio-bigquery-and-sheets`](skills/looker-studio-bigquery-and-sheets/SKILL.md) | Looker Studio dashboards over Google Sheets, BigQuery extracts, blended sources & filter hygiene. |

## Core Rules & OSS References
Shared Power BI capacity limits: **`1 GB` compressed dataset / `8` scheduled refreshes/day** (scale via PPU/Fabric `F2-F2048`). Use **`.pbip`** for Git version control. On Google stack, route `>200K`-row datasets through **BigQuery** instead of raw Sheets.

**OSS & Official:** Power BI Developer samples (`PBIP`) · Looker Studio BigQuery connector

## Connected 12-Repo Office Ecosystem
See [`docs/guides/OFFICE_ECOSYSTEM_INDEX.md`](docs/guides/OFFICE_ECOSYSTEM_INDEX.md) — links to **Excel/Sheets (`28`)**, **PowerPoint/Slides (`27`)**, **Access/SharePoint (`12`)**, plus all 9 standalone dual-platform repos!

## Install (`-Lean`)
```powershell
git clone https://github.com/HusamJad2003/powerbi-looker-agent-skills.git
cd powerbi-looker-agent-skills
.\scripts\install-skills.ps1 -Lean -Force
```

## Research Catalog
- [`data/research_catalogs/powerbi-looker-agent-skills_youtube_catalog.csv`](data/research_catalogs/powerbi-looker-agent-skills_youtube_catalog.csv) (`129` videos)

MIT License © 2026 **Husam Jad** · `husam.jad@outlook.com`

> **Guide PDF (EN + AR RTL):** [`docs/powerbi-looker-agent-skills_Guide.pdf`](docs/powerbi-looker-agent-skills_Guide.pdf)
