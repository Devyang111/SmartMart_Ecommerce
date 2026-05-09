-- ============================================================
-- SmartMart E-Commerce | Constraints & Indexes
-- V1 Operational Baseline
-- Run AFTER data has been imported into smartmart_data
-- ============================================================

-- Index on Order Date for time-based queries (monthly trends)
CREATE INDEX IF NOT EXISTS idx_order_date
    ON smartmart_data ("Order Date");

-- Index on Category for category grouping queries
CREATE INDEX IF NOT EXISTS idx_category
    ON smartmart_data ("Category");

-- Index on City Store for location-based queries
CREATE INDEX IF NOT EXISTS idx_city_store
    ON smartmart_data ("City Store");

-- Index on Product for product performance queries
CREATE INDEX IF NOT EXISTS idx_product
    ON smartmart_data ("Product");

-- Index on Customer Gender for demographic queries
CREATE INDEX IF NOT EXISTS idx_gender
    ON smartmart_data ("Customer Gender");

-- Index on Customer Age Range for demographic queries
CREATE INDEX IF NOT EXISTS idx_age_range
    ON smartmart_data ("Customer Age Range");

-- Composite index for demographic analysis (gender + age)
CREATE INDEX IF NOT EXISTS idx_gender_age
    ON smartmart_data ("Customer Gender", "Customer Age Range");

-- ============================================================
-- Verify indexes created:
-- SELECT indexname, indexdef FROM pg_indexes
-- WHERE tablename = 'smartmart_data';
-- ============================================================