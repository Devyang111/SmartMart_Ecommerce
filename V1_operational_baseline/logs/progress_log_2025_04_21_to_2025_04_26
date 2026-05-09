# SmartMart V1 — Changelog

## [1.0.0] — 2025-04-26 — Initial Release

### Added
- Flat table `smartmart_data` with 11 columns (all TEXT for locale safety)
- 185,950 rows imported from Sales_Product_Ecommerce.csv
- `oltp_schema.sql` — table definition
- `seed_data.sql` — 20 sample rows for testing
- `constraints_indexes.sql` — 6 indexes for query performance
- `views_basic_reporting.sql` — 7 reusable reporting views
- `sample_queries.sql` — 10 analysis queries with results
- `sales_summary.csv` — revenue by category export
- `top_products.csv` — top 10 products export
- `V1_PROCESS_LOG.md` — development log
- `V1_RUNBOOK.md` — reproduction steps
- `V1_TEST_MATRIX.md` — 10 test cases all passing
- `V1_VALIDATION_RULES.md` — data validation results
- `V1_EXPORT_REGISTER.csv` — export tracking

### Fixed
- European decimal format in Price Each (600,00 → 600.00)
- European decimal format in Discount (0,18 → 0.18)
- Thousands separator in Price Each (1.700.00 → 1700.00)

### Known Limitations
- All columns stored as TEXT — requires casting in every query
- No normalised schema — flat table design only
- No automated reporting — all queries manual
- No dashboard or visualisation layer