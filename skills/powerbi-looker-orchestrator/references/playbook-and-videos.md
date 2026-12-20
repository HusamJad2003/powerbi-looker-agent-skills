# powerbi-looker-orchestrator — Dual-Platform BI Architecture, Limits & Verified Videos (`v1.1.0` Experimental)

Operational BI guide comparing **Microsoft Power BI / Fabric** and **Google Looker Studio / BigQuery / Connected Sheets**, grounded in `129` verified YouTube videos (`91` EN / `38` AR).

---

## 1. Microsoft Power BI ↔ Google Looker Studio Parity Matrix

| Capability | Microsoft Power BI / Fabric | Google Looker Studio + BigQuery | Scaling / Migration Choice |
| :--- | :--- | :--- | :--- |
| **Data modeling layer** | Native **Star Schema** (VertiPaq, `1:*` single-direction) | **BigQuery SQL views** (pre-modeled warehouse layer!) | Never treat Looker Studio like VertiPaq — push joins into BigQuery SQL! |
| **Calculated metrics** | **DAX** (`CALCULATE`, `DIVIDE`, `SUMX`, Time Intelligence) | Calculated fields + SQL window functions (`SAFE_DIVIDE`) | DAX wins on dynamic filter-context math; SQL wins on giant scans |
| **Source-row sweet spot** | `<1 GB` compressed Pro (~tens of millions rows) | Raw Sheets `<200K` rows; **BigQuery** billions of rows | Route Google Sheets `>200K` rows into BigQuery immediately! |
| **Git / CI/CD support** | **`.pbip`** (`TMDL` + `PBIR` plain-text JSON folders) | Versioned BigQuery SQL/dbt + Looker Studio report copies | Enable `PBIP` preview in Power BI Desktop for PR diffs |
| **Row-Level Security** | Native static & dynamic **`RLS`** (`USERPRINCIPALNAME()`) | BigQuery authorized views / email-filter connector | Test RLS with `View as` role before publishing |
| **License / Cost model** | Pro / PPU / Fabric `F2–F2048` (`8`–`48` refreshes/day) | Looker Studio free; pay BigQuery bytes scanned (`BI Engine` opt.) | Set BigQuery `maximum_bytes_billed` / custom quota alerts |
| **Arabic RTL / BiDi** | Right-to-left canvas placement, Arabic column aliases, RTL fonts | RTL text alignment + manual chart/filter mirroring | Use `Segoe UI`/`Cairo`, isolate tickers (`YoY +14.2%`), Okabe-Ito colors |

---

## 2. Official Capacity & Refresh Limits (2026 Reference)

| Platform Tier | Model / Query Limit | Daily Scheduled Refreshes | When to Upgrade |
| :--- | :--- | :--- | :--- |
| **Power BI Pro (Shared)** | **`1 GB`** compressed dataset | **`8` / day** (API + schedule) | Dataset approaches `800 MB`, or need hourly refreshes |
| **Power BI PPU** | **`100 GB`** dataset | **`48` / day** | Need XMLA endpoint, Deployment Pipelines, bigger models |
| **Microsoft Fabric (`F2–F2048`)** | Capacity-scaled (`Direct Lake`!) | **`48` / day** + unlimited API orchestration | Enterprise semantic layer, OneLake, viewer-free `F64+` |
| **Looker Studio + Sheets** | **`~200K` rows** practical lag threshold | `15 min` default cache | Switch to **BigQuery** + scheduled **Extract** (up to `100 MB` cache!) |
| **Looker Studio Blending** | Max **`5`** data sources per blend | Live query per visual! | Push `JOIN`s into **BigQuery SQL** views (`bigquery_looker_views.sql`) |

---

## 3. BI Delivery & Anti-Pattern Audit Gate

1. **Star Schema First:** Reject wide 100-column flat Excel exports as BI models. Split into `Dim*` (`PK` unique, non-null) and `Fact*` (keys + numbers).
2. **Explicit Measures Only:** Store KPIs in `_Measures` (`DAX`) or curated SQL views — zero raw dragged implicit aggregations.
3. **One Fact Grain per Query:** Prevent double-counting when mixing Monthly Budget with Daily Sales (use `DimCalendar` month/date bridge or SQL grain alignment).
4. **Performance Budget:** Every Power BI report page should load `< 3 s` in Performance Analyzer; every Looker Studio page should stay under `10` active charts with BigQuery partition pruning enabled.
5. **Colorblind-Safe Storytelling:** Use Okabe-Ito pairs (`#0072B2` / `#009E73` vs `#D55E00`) + `▲`/`▼` indicators — never rely on raw red/green alone.

---

## 4. Arabic RTL BI Design Checklist
- Place executive KPI ribbon **Right → Left** (primary North-Star metric on the **top-right**!).
- Place navigation drawer & slicer panel on the **right edge** (`18–22%` width, collapsible).
- Reverse chronological bar/line/Gantt axes only where regional executive convention expects right-to-left reading — footnote axis direction explicitly when mixed with EN exports!
- Isolate negative percentages, currency codes (`SAR`, `USD`, `ر.س`), and ISO dates (`2026-12-20`) cleanly so BiDi reordering never flips minus signs (`14.2%-`!).

---

## 5. Top Verified YouTube Videos (129 total: 91 EN / 38 AR)
*Source catalog: [`powerbi-looker-agent-skills_youtube_catalog.csv`](../../../data/research_catalogs/powerbi-looker-agent-skills_youtube_catalog.csv)*

### English Highlights
- [How to use Microsoft Power Query](https://www.youtube.com/watch?v=0aeZX1l4JT4) — *Kevin Stratvert* (`3,458,736`v, `16.6`m, `13` ch)
- [Hands-On Power BI Tutorial Beginner to Pro [Full Course]](https://www.youtube.com/watch?v=77jIzgvCIYY) — *Pragmatic Works* (`3,429,042`v, `182.3`m, `8` ch)
- [Learn Power BI in 7 Hours | Full Beginner to Advanced Course](https://www.youtube.com/watch?v=KdC5R7oPCAI) — *Satish Dhawale* (`2,800,723`v, `423.5`m, `30` ch)
- [Power BI Full Course Tutorial (8+ Hours)](https://www.youtube.com/watch?v=e6QD8lP-m6E) — *Learn Skills Daily* (`2,561,682`v, `499.7`m, `14` ch)
- [Power BI Tutorial for Beginners](https://www.youtube.com/watch?v=VaOhNqNtGGE) — *Kevin Stratvert* (`2,400,181`v, `12.2`m, `18` ch)
- [How to use Power BI DAX - Tutorial](https://www.youtube.com/watch?v=waG_JhBgUpM) — *Kevin Stratvert* (`1,672,167`v, `20` ch)
- [Master Power BI Essentials in Just 15 minutes](https://www.youtube.com/watch?v=nkmHqs1I_z0) — *Kenji Explains* (`1,195,681`v, `5` ch)

### Arabic Highlights
- [تصميم لوحة تفاعلية على برنامج Power BI Dashboard 01](https://www.youtube.com/watch?v=9RfzeKa0bDw) — *ALMUNTHIR SAFFAN (المنذر سفان)* (`403,024`v, `20.0`m)
- [شرح برنامج power Bi في 35 دقيقة | تحليل البيانات](https://www.youtube.com/watch?v=yTtFVaiOUqY) — *أحمد الدسوقي Ahmed Eldssouki* (`101,628`v, `32.4`m, `6` ch)
- [داشبورد Power BI في 60 ثانية فقط!](https://www.youtube.com/watch?v=W-KZEEcf8Y8) — *Emad Khalil* (`95,769`v, `1.1`m)
- [بفيديو واحد - تعلم برنامج Power BI من الصفر للاحتراف](https://www.youtube.com/watch?v=wElAemQDtO0) — *Hani tech* (`90,400`v, `262.8`m, `13` ch)

---

## 6. Starter Templates
- [`templates/dax_enterprise_starter.dax`](../../../templates/dax_enterprise_starter.dax) — 18 production DAX measures (YTD, YoY%, Margin%, Rolling 3M, KPI switcher, RLS, format guards)
- [`templates/bigquery_looker_views.sql`](../../../templates/bigquery_looker_views.sql) — Partitioned/clustered BigQuery BI views feeding Looker Studio past `200K` rows
