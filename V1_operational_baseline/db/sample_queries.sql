-- ============================================================
-- SmartMart E-Commerce | Sample Queries
-- V1 Operational Baseline
-- All queries run on smartmart_data table
-- ============================================================

-- ─── 1. TOTAL OVERVIEW ──────────────────────────────────────
SELECT
    COUNT(DISTINCT "Order ID")                                               AS total_orders,
    SUM("Quantity Ordered"::INT)                                             AS total_items_sold,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS total_revenue,
    ROUND(AVG("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS avg_order_value
FROM smartmart_data;
-- Result: 169437 orders | 1854190 items | $263,663,843 revenue


-- ─── 2. REVENUE BY CATEGORY ─────────────────────────────────
SELECT
    "Category"                                                               AS category,
    COUNT(*)                                                                 AS orders,
    SUM("Quantity Ordered"::INT)                                             AS units_sold,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY "Category"
ORDER BY revenue DESC;
-- Top: Laptop $92.6M | Phone $68.6M | Monitor $48.8M


-- ─── 3. MONTHLY SALES TREND ─────────────────────────────────
SELECT
    TO_CHAR("Order Date"::TIMESTAMP, 'YYYY-MM')                             AS month,
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY month
ORDER BY month;
-- Peak: Dec 2019 $35.3M | Oct 2019 $28.3M | Apr 2019 $25.8M


-- ─── 4. TOP 10 PRODUCTS BY REVENUE ──────────────────────────
SELECT
    "Product"                                                                AS product,
    SUM("Quantity Ordered"::INT)                                             AS units_sold,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY "Product"
ORDER BY revenue DESC
LIMIT 10;
-- #1 Macbook Pro $61.4M | #2 iPhone $36.6M | #3 ThinkPad $31.2M


-- ─── 5. SALES BY CITY ───────────────────────────────────────
SELECT
    "City Store"                                                             AS city,
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY "City Store"
ORDER BY revenue DESC;
-- Dallas $54.1M | NYC $53.2M | LA $52.9M | SF $52.0M | Boston $51.4M


-- ─── 6. CUSTOMER DEMOGRAPHICS ───────────────────────────────
SELECT
    "Customer Gender"                                                        AS gender,
    "Customer Age Range"                                                     AS age_range,
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY "Customer Gender", "Customer Age Range"
ORDER BY revenue DESC;
-- Top segment: Female 26-30 | Females outspend Males across all age groups


-- ─── 7. DISCOUNT IMPACT ANALYSIS ────────────────────────────
SELECT
    CASE
        WHEN "Discount"::FLOAT = 0     THEN 'No Discount'
        WHEN "Discount"::FLOAT <= 0.10 THEN '1-10%'
        WHEN "Discount"::FLOAT <= 0.20 THEN '11-20%'
        WHEN "Discount"::FLOAT <= 0.30 THEN '21-30%'
        ELSE '30%+'
    END                                                                      AS discount_band,
    COUNT(*)                                                                 AS orders,
    ROUND(AVG("Quantity Ordered"::INT), 1)                                   AS avg_qty,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY discount_band
ORDER BY revenue DESC;
-- 1-10% band drives most revenue at $95.5M


-- ─── 8. DAY OF WEEK PERFORMANCE ─────────────────────────────
SELECT
    TO_CHAR("Order Date"::TIMESTAMP, 'Day')                                  AS day_of_week,
    EXTRACT(DOW FROM "Order Date"::TIMESTAMP)                                AS dow_num,
    COUNT(DISTINCT "Order ID")                                               AS orders,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY day_of_week, dow_num
ORDER BY dow_num;


-- ─── 9. LOW REVENUE PRODUCTS (SLOW MOVERS) ──────────────────
SELECT
    "Product"                                                                AS product,
    "Category"                                                               AS category,
    SUM("Quantity Ordered"::INT)                                             AS units_sold,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue
FROM smartmart_data
GROUP BY "Product", "Category"
ORDER BY revenue ASC
LIMIT 5;


-- ─── 10. REVENUE SHARE % BY CATEGORY ────────────────────────
SELECT
    "Category"                                                               AS category,
    ROUND(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))::NUMERIC, 2)                             AS revenue,
    ROUND(100.0 * SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))
        / SUM(SUM("Quantity Ordered"::INT * "Price Each"::FLOAT
        * (1 - "Discount"::FLOAT))) OVER ()
        , 2)                                                                 AS revenue_pct
FROM smartmart_data
GROUP BY "Category"
ORDER BY revenue DESC;