-- ============================================================
-- SmartMart V2 | Star Schema — fact_sales
-- ============================================================

CREATE TABLE IF NOT EXISTS fact_sales (
    sale_id          SERIAL PRIMARY KEY,
    order_id         TEXT,
    product_name     TEXT,
    gender           TEXT,
    age_range        TEXT,
    city_store       TEXT,
    order_date       TIMESTAMP,
    quantity_ordered INT,
    price_each       FLOAT,
    discount         FLOAT,
    line_total       FLOAT,
    discount_amt     FLOAT,
    order_month      TEXT,
    order_quarter    TEXT,
    season           TEXT,
    discount_band    TEXT,
    order_tier       TEXT
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_fs_order_date    ON fact_sales (order_date);
CREATE INDEX IF NOT EXISTS idx_fs_product       ON fact_sales (product_name);
CREATE INDEX IF NOT EXISTS idx_fs_city          ON fact_sales (city_store);
CREATE INDEX IF NOT EXISTS idx_fs_gender        ON fact_sales (gender);
CREATE INDEX IF NOT EXISTS idx_fs_month         ON fact_sales (order_month);
CREATE INDEX IF NOT EXISTS idx_fs_quarter       ON fact_sales (order_quarter);
CREATE INDEX IF NOT EXISTS idx_fs_season        ON fact_sales (season);
CREATE INDEX IF NOT EXISTS idx_fs_tier          ON fact_sales (order_tier);