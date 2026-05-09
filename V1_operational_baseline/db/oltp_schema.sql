-- ============================================================
-- SmartMart E-Commerce | OLTP Schema
-- V1 Operational Baseline
-- ============================================================

-- Drop if exists (for clean re-runs)
DROP TABLE IF EXISTS smartmart_data;

-- Main sales data table (flat structure matching source CSV)
CREATE TABLE smartmart_data (
    "Order ID"                  TEXT,
    "Product"                   TEXT,
    "Quantity Ordered"          TEXT,
    "Price Each"                TEXT,
    "Order Date"                TEXT,
    "Customer Shipping Address" TEXT,
    "City Store"                TEXT,
    "Category"                  TEXT,
    "Customer Gender"           TEXT,
    "Customer Age Range"        TEXT,
    "Discount"                  TEXT
);

-- ============================================================
-- Notes:
-- Columns stored as TEXT to handle locale-specific formatting
-- (e.g. comma decimals like 600,00) during initial import.
-- Use constraints_indexes.sql to add indexes after data load.
-- Use views_basic_reporting.sql for typed, cleaned views.
-- ============================================================