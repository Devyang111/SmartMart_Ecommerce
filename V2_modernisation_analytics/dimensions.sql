-- ============================================================
-- SmartMart V2 | Star Schema — Dimension Tables
-- ============================================================

-- ─── dim_product ────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS dim_product (
    product_id   SERIAL PRIMARY KEY,
    product_name TEXT NOT NULL UNIQUE,
    category     TEXT,
    unit_price   FLOAT
);

-- ─── dim_customer ───────────────────────────────────────────
CREATE TABLE IF NOT EXISTS dim_customer (
    customer_id SERIAL PRIMARY KEY,
    gender      TEXT,
    age_range   TEXT,
    city_store  TEXT
);

-- ─── dim_date ───────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS dim_date (
    date_id      SERIAL PRIMARY KEY,
    date         DATE NOT NULL UNIQUE,
    day          INT,
    month        INT,
    month_name   TEXT,
    quarter      INT,
    year         INT,
    day_of_week  TEXT,
    week         INT
);

-- ─── dim_city ───────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS dim_city (
    city_id    SERIAL PRIMARY KEY,
    city_name  TEXT NOT NULL UNIQUE
);

-- ─── dim_category ───────────────────────────────────────────
CREATE TABLE IF NOT EXISTS dim_category (
    category_id   SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE
);