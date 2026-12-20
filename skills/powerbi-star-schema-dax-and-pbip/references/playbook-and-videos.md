# Power BI Star Schema, DAX Patterns, RLS & PBIP Git Guide (`v1.1.0` Experimental)

Production engineering playbook for **Microsoft Power BI Desktop & Fabric** semantic models, explicit **DAX**, dynamic **RLS**, **`PBIP` (`TMDL`) Git version control**, and `1 GB` / `8`-refresh optimization.

---

## 1. Star Schema & Model Hygiene Checklist

1. **Disable `Auto date/time`:** `File > Options > Data Load > Time intelligence` → uncheck **`Auto date/time for new files`** (prevents hidden bloated local date tables per column!).
2. **Create a Gap-Free `DimCalendar`:** Spanning `Jan 1` of earliest transaction year to `Dec 31` of latest year (`Design > Mark as Date Table` on `[Date]`).
3. **Strict `1:*` Single-Direction Relationships:** Every `Dim*` table (`unique non-null PK`) filters `Fact*` (`FK`). Hide all `Fact*` foreign keys from Report View!
4. **Role-Playing Dates (`USERELATIONSHIP`):** Keep `OrderDate` **active** and `ShipDate` / `DueDate` **inactive**; activate inside measures via `CALCULATE([Orders], USERELATIONSHIP(FactSales[ShipDate], DimCalendar[Date]))`.
5. **Dedicated `_Measures` Table:** Create a blank 1-column table named `_Measures` (`Enter Data`), store all KPIs in **Display Folders** (`01_Core`, `02_Time_Intelligence`, `03_Variance`, `04_Dynamic_UI`), then hide `Column1`.
6. **Strip High-Cardinality Unused Columns:** Remove `Notes`, raw GUIDs, `DateTime` milliseconds, and duplicate text descriptions in Power Query (`1 GB` Pro model RAM drops `40–70%`!).

---

## 2. Production DAX Rules (Pair With `templates/dax_enterprise_starter.dax`)

- **Use `VAR ... RETURN`:** Evaluates base expressions once inside VertiPaq Formula Engine — cleaner AND faster!
- **Always `DIVIDE(num, den, 0)`:** Never write bare `/` (throws `Infinity` / `NaN` on zero denominators).
- **Avoid `FILTER(FactTable, ...)` Over Multi-Million Rows:** Use direct boolean column predicates inside `CALCULATE(..., DimProduct[Category] = "Bikes")` — auto-converted to fast Storage Engine filters!
- **Use `KEEPFILTERS()`** when you want an inner filter predicate to **intersect** with slicer selections instead of silently overwriting them.
- **Dynamic KPI Switcher (`SELECTEDVALUE` + `SWITCH`):** Drive one crisp chart with a disconnected `MetricSelector` table (`Revenue`, `Gross Profit`, `Orders`, `Margin %`) — note: apply `FORMAT()` **only inside string display measures**, or use **Dynamic Format Strings for Measures** so numeric Y-axes stay sortable!
- **Dynamic Row-Level Security (`RLS`):**
  ```dax
  // Security role filter expression on DimEmployee / DimSecurityMap
  [UserEmail] = USERPRINCIPALNAME()
  ```
  Test **every** role in Desktop via `Modeling > View as` before publishing, then map Entra ID security groups (not individual emails!) in Power BI Service.

---

## 3. `.pbip` + `TMDL` Git Version Control Workflow

Binary `.pbix` files cannot be diffed, merged, or code-reviewed. Enable **Power BI Project (`.pbip`)**:
1. `File > Options > Preview features` → enable **Power BI Project (`.pbip`) save option** + **Store semantic model using TMDL format** + **PBIR report format**.
2. Save as `.pbip`: generates clean human-readable folders:
   - `MyReport.pbip` (pointer)
   - `MyReport.SemanticModel/definition/tables/*.tmdl` (diffable DAX & columns!)
   - `MyReport.Report/definition/pages/...` (diffable visuals & filters!)
3. Add `**/.pbi/localSettings.json` and `**/cache.abf` to `.gitignore`!
4. Run **Tabular Editor Best Practice Analyzer (BPA)** before merging PRs.

---

## 4. `1 GB` / `8`-Refresh Scaling & Troubleshooting Matrix

| Symptom / Error | Root Cause | Resolution |
| :--- | :--- | :--- |
| Refresh fails: *"Dataset exceeds 1 GB"* | Pro shared cap hit; unoptimized `DateTime` or text IDs in Fact | Split `DateTime`, disable `Auto date/time`, drop unused cols, configure **Incremental Refresh** (`RangeStart`/`RangeEnd`), or upgrade to PPU/Fabric |
| Scheduled refresh disabled (>8/day) | Hit **Pro `8`/day** ceiling (includes API refreshes!) | Consolidate ETL schedule or upgrade to PPU/Fabric (`48`/day) |
| `SAMEPERIODLASTYEAR` shows blank/wrong | `DimCalendar` has gaps, or visual uses `Fact[OrderDate]` | Mark gap-free `DimCalendar` as Date Table; drag `DimCalendar[Year/Month]` onto axes |
| Visual slow (`>5 s` DAX query) | High-cardinality `DISTINCTCOUNT`, `FILTER(ALL(Fact))`, or `Bi-dir` join | Capture via **Performance Analyzer → Copy query → DAX Studio** (`Server Timings` FE vs SE!) |
| Totals row of `Margin %` is wrong | Calculated column `SUM()` instead of measure | Replace with explicit `DIVIDE([Gross Profit], [Total Revenue], 0)` measure |
| Arabic column headers / labels garbled | Wrong font or mixed raw BiDi strings | Use `Segoe UI` / `Cairo`; verify UTF-8 in SQL/CSV sources (`65001`) |

---

## 5. Verified Power BI & DAX Video References
- [Hands-On Power BI Tutorial Beginner to Pro [Full Course]](https://www.youtube.com/watch?v=77jIzgvCIYY) — *Pragmatic Works* (`3,429,042`v, `182.3`m, `8` ch)
- [Learn Power BI in 7 Hours | Full Beginner to Advanced Course](https://www.youtube.com/watch?v=KdC5R7oPCAI) — *Satish Dhawale* (`2,800,723`v, `423.5`m, `30` ch)
- [How to use Power BI DAX - Tutorial](https://www.youtube.com/watch?v=waG_JhBgUpM) — *Kevin Stratvert* (`1,672,167`v, `20` ch)
- [Power BI DAX Tutorial with Examples](https://www.youtube.com/watch?v=T0geCaVBXXE) — *Rishabh Mishra* (`606,933`v, `9` ch)
- [تصميم لوحة تفاعلية على برنامج Power BI Dashboard 01](https://www.youtube.com/watch?v=9RfzeKa0bDw) — *ALMUNTHIR SAFFAN* (`403,024`v, `20.0`m)
- [بفيديو واحد - تعلم برنامج Power BI من الصفر للاحتراف](https://www.youtube.com/watch?v=wElAemQDtO0) — *Hani tech* (`90,400`v, `262.8`m, `13` ch)

- **Copy-Ready Starter:** [`templates/dax_enterprise_starter.dax`](../../../templates/dax_enterprise_starter.dax)
