-- =============================================================================
-- powerbi-looker-agent-skills v1.1.0 — BigQuery Partitioned Views for Looker Studio
-- Purpose: Scale past Google Sheets' ~200K-row ceiling with partition pruning,
--          clustering, SAFE_DIVIDE ratios, and zero SELECT * waste.
-- Replace `your_project.analytics` with your own GCP project and dataset IDs.
-- =============================================================================

-- 1. Recommended partitioned & clustered physical fact table DDL (run once)
CREATE TABLE IF NOT EXISTS `your_project.analytics.fact_sales_daily`
(
  order_date       DATE      NOT NULL,
  order_id         STRING    NOT NULL,
  region           STRING    NOT NULL,
  channel          STRING    NOT NULL,
  category         STRING    NOT NULL,
  customer_id      STRING    NOT NULL,
  sku              STRING    NOT NULL,
  qty              INT64     NOT NULL,
  gross_amount     NUMERIC   NOT NULL,
  discount_amount  NUMERIC   NOT NULL,
  net_amount       NUMERIC   NOT NULL,
  total_cost       NUMERIC   NOT NULL,
  currency_code    STRING    NOT NULL
)
PARTITION BY order_date
CLUSTER BY region, channel, category
OPTIONS (
  require_partition_filter = TRUE,
  description = 'Daily sales fact table partitioned by order_date for Looker Studio.'
);

-- 2. Executive KPI View (pre-aggregated daily grain -> fast, cheap scans!)
CREATE OR REPLACE VIEW `your_project.analytics.vw_looker_sales_exec` AS
SELECT
  f.order_date,
  DATE_TRUNC(f.order_date, MONTH)                          AS order_month,
  f.region,
  f.channel,
  f.category,
  f.currency_code,
  COUNT(DISTINCT f.order_id)                               AS total_orders,
  COUNT(DISTINCT f.customer_id)                            AS active_customers,
  SUM(f.qty)                                               AS total_qty,
  SUM(f.gross_amount)                                      AS gross_revenue,
  SUM(f.discount_amount)                                   AS total_discount,
  SUM(f.net_amount)                                        AS net_revenue,
  SUM(f.total_cost)                                        AS total_cost,
  SUM(f.net_amount) - SUM(f.total_cost)                    AS gross_profit,
  SAFE_DIVIDE(
    SUM(f.net_amount) - SUM(f.total_cost),
    SUM(f.net_amount)
  )                                                        AS gross_margin_pct,
  SAFE_DIVIDE(SUM(f.net_amount), COUNT(DISTINCT f.order_id)) AS avg_order_value
FROM `your_project.analytics.fact_sales_daily` AS f
WHERE f.order_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 24 MONTH)
GROUP BY
  f.order_date,
  order_month,
  f.region,
  f.channel,
  f.category,
  f.currency_code;

-- 3. Monthly YoY Trend View (avoids Looker Studio self-blends!)
CREATE OR REPLACE VIEW `your_project.analytics.vw_looker_monthly_yoy` AS
WITH monthly AS (
  SELECT
    DATE_TRUNC(order_date, MONTH) AS order_month,
    region,
    SUM(net_amount)               AS net_revenue,
    SUM(net_amount - total_cost)  AS gross_profit
  FROM `your_project.analytics.fact_sales_daily`
  WHERE order_date >= DATE_SUB(DATE_TRUNC(CURRENT_DATE(), MONTH), INTERVAL 36 MONTH)
  GROUP BY order_month, region
)
SELECT
  order_month,
  region,
  net_revenue,
  gross_profit,
  LAG(net_revenue, 12) OVER (PARTITION BY region ORDER BY order_month) AS net_revenue_ly,
  SAFE_DIVIDE(
    net_revenue - LAG(net_revenue, 12) OVER (PARTITION BY region ORDER BY order_month),
    LAG(net_revenue, 12) OVER (PARTITION BY region ORDER BY order_month)
  ) AS yoy_growth_pct,
  AVG(net_revenue) OVER (
    PARTITION BY region
    ORDER BY order_month
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
  ) AS rolling_3m_revenue
FROM monthly;

-- 4. Optional Authorized Viewer Row-Level Security filter example
-- Bind to BigQuery Authorized View or Looker Studio "Filter by email".
CREATE OR REPLACE VIEW `your_project.analytics.vw_looker_sales_rls` AS
SELECT v.*
FROM `your_project.analytics.vw_looker_sales_exec` AS v
INNER JOIN `your_project.analytics.dim_rls_region_access` AS r
  ON v.region = r.region
WHERE LOWER(r.user_email) = LOWER(SESSION_USER());
