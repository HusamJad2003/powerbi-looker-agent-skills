# Looker Studio, BigQuery SQL Views, BI Engine & Connected Sheets (`v1.1.0` Experimental)

Production Google BI architecture for fast, cost-controlled **Looker Studio** dashboards backed by **BigQuery** partitioned/clustered views, **Connected Sheets**, and clean data blending beyond the **`200K`-row** Sheet ceiling.

---

## 1. When to Leave Raw Google Sheets for BigQuery

| Row Count / Profile | Recommended Google Stack | Why |
| :--- | :--- | :--- |
| `< 50K` rows, simple ops tracker | Google Sheets → Looker Studio native connector | Zero GCP setup; fast edits |
| `50K – 200K` rows, multi-tab dashboard | **Scheduled Extract Data** in Looker Studio (`<100 MB` compressed!) | Cuts live Sheet API timeouts & quota errors |
| **`> 200K` rows**, historical logs, ERP/GA4 | **BigQuery Partitioned Table + BI View** → Looker Studio | Instant columnar scans, SQL joins, zero Sheet cell-cap crashes (`10M` cell Sheet ceiling!) |
| Ad-hoc spreadsheet analysts on huge data | **Google Sheets Connected Sheets** → BigQuery | Analysts use PivotTables/formulas directly on billions of rows without downloading! |

---

## 2. BigQuery Cost & Speed Engineering Rules

1. **Always Partition by `DATE(order_date)`** (`PARTITION BY order_date` or `DATE_TRUNC(event_ts, DAY)`): Looker Studio's **Date Range Control** automatically sends `WHERE order_date BETWEEN ...`, cutting scanned bytes `90–98%`!
2. **Cluster by Top 1–4 Slicer Columns** (`CLUSTER BY region, channel, category`): dramatically lowers bytes billed on filtered slices.
3. **Never `SELECT *` in Reporting Views:** Project only columns needed by the dashboard (`bigquery_looker_views.sql`).
4. **Pre-Compute Ratios Safely:** Always use **`SAFE_DIVIDE(num, den)`** — avoid storing pre-averaged percentages inside row grains (compute `SUM(profit) / SUM(revenue)` at Looker aggregation time!).
5. **Enable BigQuery BI Engine (Optional):** Sub-second in-memory acceleration for executive Looker Studio boards (small GB reservation handles hot reporting views).
6. **Hard Cost Safety:** Set **`maximum_bytes_billed`** / project custom daily query quota inside GCP Billing + IAM so one bad dashboard filter never burns unexpected spend!

---

## 3. Looker Studio Data Blending Rules & Filter Hygiene

- **Hard Cap:** Max **`5` data sources** per blended widget (`Left Outer` default!).
- **Avoid Live Blends for Heavy Fact Tables:** Blends run **N separate queries + in-browser join** on every click. Move `Fact LEFT JOIN Dim` upstream into **BigQuery SQL** (`templates/bigquery_looker_views.sql`)!
- **When Blending Is Right:** Tiny summary goal table (12 rows in Sheets) left-joined to aggregated BigQuery monthly actuals (`Year-Month` exact matching date format!).
- **Filter Control Hygiene:**
  - Group global slicers cleanly at the top (or **right column for Arabic RTL**!).
  - Lock report-level `Date Range Control` to **Last 90 Days / YTD** instead of "All Time" so first load stays fast and cheap.
  - Use **Cross-filtering** judiciously (disable on sparkline/benchmark tiles you don't want accidentally filtered!).
  - Keep **<= 8–10 charts per page** — paginate executive summary / deep-dive / raw-table tabs.

---

## 4. Arabic RTL & Looker Studio Formatting Tips
- Set text box/table alignment to **Right** for Arabic labels; keep numeric KPI cells **Tabular / Right-aligned** with explicit currency symbols (`SAR`, `ر.س`, `USD`).
- Watch **negative sign flipping** in BiDi labels (`-12.4%` rendering as `12.4%-`) — separate arrows (`▲`/`▼`) from plain unsigned figures or test in **Chrome PDF export** before board delivery!
- Use clean Unicode fonts supported in Looker Studio (`Cairo`, `Tajawal`, `Noto Sans Arabic`, `Roboto` fallback).

---

## 5. Troubleshooting Matrix

| Symptom / Error | Root Cause | Fix |
| :--- | :--- | :--- |
| *"Too many rows / System Error"* on Sheets source | Sheet >200K rows, formulas recalculating, or merged headers | Clean Row 1 headers, convert to BigQuery table, use `Extract Data` if `<100 MB` |
| Slow dashboard (`8–20 s` spinner) | Unpartitioned BigQuery view, `SELECT *`, or live 4-way blend | Partition by `DATE`, cluster by filter cols, materialize `TABLE` or scheduled **Extract** |
| Unexpectedly huge BigQuery bill | Default Date Range = "All Time" + high refresh traffic | Force default `Date Range` (`Last 30/90 days`), enable `BI Engine`, set daily quota cap |
| Wrong totals after Data Blend | `Left Outer` fan-out (`1:*` duplicate keys on right!) | Deduplicate join keys in SQL first; verify `COUNT(DISTINCT order_id)` matches baseline |
| `"Invalid Date"` on imported CSV | `DD/MM/YYYY` string parsed as `MM/DD/YYYY` | Store ISO `YYYY-MM-DD` dates in BigQuery `DATE` type (`PARSE_DATE('%d/%m/%Y', raw)`) |

---

## 6. Cross-Platform Parity & Starter SQL
- **Looker Studio + BigQuery** ↔ **Power BI + Fabric Lakehouse / SQL**
- **Connected Sheets** ↔ **Excel Power Query + Data Model PivotTables**
- **Scheduled Extract (`100 MB`)** ↔ **Power BI Import Mode (`1 GB` Pro)**
- **Starter Template:** [`templates/bigquery_looker_views.sql`](../../../templates/bigquery_looker_views.sql)

## 7. Verified Video References
- [How to use Microsoft Power Query](https://www.youtube.com/watch?v=0aeZX1l4JT4) — *Kevin Stratvert* (`3,458,736`v, `16.6`m, `13` ch) — ETL conceptual parity
- [Master Power BI Essentials in Just 15 minutes](https://www.youtube.com/watch?v=nkmHqs1I_z0) — *Kenji Explains* (`1,195,681`v, `5` ch) — KPI layout parity
- [شرح برنامج power Bi في 35 دقيقة](https://www.youtube.com/watch?v=yTtFVaiOUqY) — *أحمد الدسوقي* (`101,628`v, `32.4`m, `6` ch)
