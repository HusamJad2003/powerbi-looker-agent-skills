# AGENTS.md — `powerbi-looker-agent-skills` (`v1.0.0` Experimental)

Standalone dual-platform skills for **Microsoft Power BI & Google Looker Studio** (works on BOTH Microsoft 365 & Google Workspace!).

- Rules: Shared Power BI capacity limits: **`1 GB` compressed dataset / `8` scheduled refreshes/day** (scale via PPU/Fabric `F2-F2048`). Use **`.pbip`** for Git version control. On Google stack, route `>200K`-row datasets through **BigQuery** instead of raw Sheets.
- Full 12-repo ecosystem: `docs/guides/OFFICE_ECOSYSTEM_INDEX.md`
