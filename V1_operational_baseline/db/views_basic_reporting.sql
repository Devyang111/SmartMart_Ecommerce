-- ============================================================
-- SmartMart E-Commerce | Basic Reporting Views
-- V1 Operational Baseline
-- ============================================================

-- ─── HELPER: Typed clean view of raw data ───────────────────
CREATE OR REPLACE VIEW v_smartmart_clean AS
SELECT
    "Order ID"                                                        AS order_id,
    "Product"                                                         AS product,
    "Quantity Ordered"::INT                                           AS quantity_ordered,
    REPLACE("Price Each", ',', '.')::FLOAT                           AS price_each,
    "Order Date"::TIMESTAMP                                           AS order_date,
    "Customer Shipping Address"                                       AS shipping_address,
    "City Store"                                                      AS city_store,
    "Category"                                                        AS category,
    "Customer Gender"                                                 AS customer_gender,
    "Customer Age Range"                                              AS customer_age_range,
    REPLACE("Discount", ',', '.')::FLOAT                             AS discount,
    -- Derived columns
    "Quantity Ordered"::INT
        * REPLACE("Price Each", ',', '.')::FLOAT
        * (1 - REPLACE("Discount", ',', '.')::FLOAT)                 AS line_total,
    TO_CHAR("Order Date"::TIMESTAMP, 'YYYY-MM')                      AS order_month,
    TO_CHAR("Order Date"::TIMESTAMP, 'YYYY')                         AS order_year
FROM smartmart_data;


-- ─── VIEW 1: Revenue by Category ────────────────────────────
CREATE OR REPLACE VIEW v_revenue_by_category AS
SELECT
    category,
    COUNT(DISTINCT order_id)               AS total_orders,
    SUM(quantity_ordered)                  AS units_sold,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY category
ORDER BY revenue DESC;


-- ─── VIEW 2: Monthly Sales Trend ────────────────────────────
CREATE OR REPLACE VIEW v_monthly_sales AS
SELECT
    order_month                            AS month,
    COUNT(DISTINCT order_id)               AS total_orders,
    SUM(quantity_ordered)                  AS units_sold,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY order_month
ORDER BY order_month;


-- ─── VIEW 3: Top Products ────────────────────────────────────
CREATE OR REPLACE VIEW v_top_products AS
SELECT
    product,
    SUM(quantity_ordered)                  AS units_sold,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY product
ORDER BY revenue DESC;


-- ─── VIEW 4: Sales by City ───────────────────────────────────
CREATE OR REPLACE VIEW v_sales_by_city AS
SELECT
    city_store,
    COUNT(DISTINCT order_id)               AS total_orders,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY city_store
ORDER BY revenue DESC;


-- ─── VIEW 5: Customer Demographics ──────────────────────────
CREATE OR REPLACE VIEW v_customer_demographics AS
SELECT
    customer_gender,
    customer_age_range,
    COUNT(DISTINCT order_id)               AS total_orders,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY customer_gender, customer_age_range
ORDER BY revenue DESC;


-- ─── VIEW 6: Discount Impact ─────────────────────────────────
CREATE OR REPLACE VIEW v_discount_impact AS
SELECT
    CASE
        WHEN discount = 0          THEN 'No Discount'
        WHEN discount <= 0.10      THEN '1-10%'
        WHEN discount <= 0.20      THEN '11-20%'
        WHEN discount <= 0.30      THEN '21-30%'
        ELSE '30%+'
    END                                    AS discount_band,
    COUNT(*)                               AS orders,
    ROUND(AVG(quantity_ordered), 1)        AS avg_quantity,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY discount_band
ORDER BY revenue DESC;


-- ─── VIEW 7: Daily Sales (Day of Week) ──────────────────────
CREATE OR REPLACE VIEW v_sales_by_day AS
SELECT
    TO_CHAR(order_date, 'Day')             AS day_of_week,
    EXTRACT(DOW FROM order_date)           AS dow_number,
    COUNT(DISTINCT order_id)               AS total_orders,
    ROUND(SUM(line_total)::NUMERIC, 2)     AS revenue
FROM v_smartmart_clean
GROUP BY day_of_week, dow_number
ORDER BY dow_number;


-- ============================================================
-- Usage:
-- SELECT * FROM v_revenue_by_category;
-- SELECT * FROM v_monthly_sales;
-- SELECT * FROM v_top_products LIMIT 10;
-- SELECT * FROM v_sales_by_city;
-- SELECT * FROM v_customer_demographics;
-- SELECT * FROM v_discount_impact;
-- SELECT * FROM v_sales_by_day;
-- ============================================================