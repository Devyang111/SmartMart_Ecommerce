-- ============================================================
-- SmartMart V2 | Warehouse Views (Semantic Layer)
-- ============================================================

-- ─── Revenue Summary ────────────────────────────────────────
CREATE OR REPLACE VIEW v_revenue_summary AS
SELECT
    COUNT(DISTINCT order_id)                        AS total_orders,
    SUM(quantity_ordered)                           AS total_units,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS total_revenue,
    ROUND(AVG(line_total)::NUMERIC, 2)              AS avg_order_value,
    ROUND(SUM(discount_amt)::NUMERIC, 2)            AS total_discount_given
FROM fact_sales;

-- ─── Monthly Trend ──────────────────────────────────────────
CREATE OR REPLACE VIEW v_monthly_trend AS
SELECT
    order_month,
    COUNT(DISTINCT order_id)                        AS orders,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue,
    ROUND(AVG(line_total)::NUMERIC, 2)              AS avg_order_value
FROM fact_sales
GROUP BY order_month
ORDER BY order_month;

-- ─── Revenue by Category ────────────────────────────────────
CREATE OR REPLACE VIEW v_revenue_by_category AS
SELECT
    p.category,
    COUNT(DISTINCT f.order_id)                      AS orders,
    SUM(f.quantity_ordered)                         AS units_sold,
    ROUND(SUM(f.line_total)::NUMERIC, 2)            AS revenue,
    ROUND(
        100.0 * SUM(f.line_total)::NUMERIC /
        SUM(SUM(f.line_total)::NUMERIC) OVER ()
    , 2)                                            AS revenue_pct
FROM fact_sales f
JOIN dim_product p ON f.product_name = p.product_name
GROUP BY p.category
ORDER BY revenue DESC;

-- ─── Top Products ───────────────────────────────────────────
CREATE OR REPLACE VIEW v_top_products AS
SELECT
    product_name,
    SUM(quantity_ordered)                           AS units_sold,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue
FROM fact_sales
GROUP BY product_name
ORDER BY revenue DESC;

-- ─── City Performance ───────────────────────────────────────
CREATE OR REPLACE VIEW v_city_performance AS
SELECT
    city_store,
    COUNT(DISTINCT order_id)                        AS orders,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue,
    ROUND(AVG(line_total)::NUMERIC, 2)              AS avg_order_value
FROM fact_sales
GROUP BY city_store
ORDER BY revenue DESC;

-- ─── Customer Segments ──────────────────────────────────────
CREATE OR REPLACE VIEW v_customer_segments AS
SELECT
    gender,
    age_range,
    COUNT(DISTINCT order_id)                        AS orders,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue,
    ROUND(AVG(line_total)::NUMERIC, 2)              AS avg_order_value
FROM fact_sales
GROUP BY gender, age_range
ORDER BY revenue DESC;

-- ─── Seasonal Performance ───────────────────────────────────
CREATE OR REPLACE VIEW v_seasonal_performance AS
SELECT
    season,
    order_quarter,
    COUNT(DISTINCT order_id)                        AS orders,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue
FROM fact_sales
GROUP BY season, order_quarter
ORDER BY revenue DESC;

-- ─── MoM Growth ─────────────────────────────────────────────
CREATE OR REPLACE VIEW v_mom_growth AS
SELECT
    order_month,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue,
    ROUND(SUM(line_total)::NUMERIC, 2) -
        LAG(ROUND(SUM(line_total)::NUMERIC, 2))
        OVER (ORDER BY order_month)                 AS mom_change,
    ROUND(
        100.0 * (SUM(line_total)::NUMERIC -
        LAG(SUM(line_total)::NUMERIC)
        OVER (ORDER BY order_month)) /
        NULLIF(LAG(SUM(line_total)::NUMERIC)
        OVER (ORDER BY order_month), 0)
    , 2)                                            AS mom_growth_pct
FROM fact_sales
GROUP BY order_month
ORDER BY order_month;

-- ─── Discount Impact ─────────────────────────────────────────
CREATE OR REPLACE VIEW v_discount_impact AS
SELECT
    discount_band,
    COUNT(*)                                        AS orders,
    ROUND(AVG(quantity_ordered)::NUMERIC, 1)        AS avg_quantity,
    ROUND(SUM(line_total)::NUMERIC, 2)              AS revenue
FROM fact_sales
GROUP BY discount_band
ORDER BY revenue DESC;