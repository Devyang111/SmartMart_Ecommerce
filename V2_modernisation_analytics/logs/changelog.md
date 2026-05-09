# SmartMart V2 — Changelog

## [2.0.0] — 2025-05-03 — Analytics Modernisation Complete

### Added
- Python ETL pipeline (extract_csv.py, clean.py, enrich.py, load_warehouse.py, run_etl.py)
- 9 derived columns: line_total, discount_amt, order_month, order_year, order_quarter, order_day, season, discount_band, order_tier
- Star schema: fact_sales (185,950 rows) + dim_product + dim_customer + dim_date + dim_city
- 9 semantic layer views: v_revenue_summary, v_monthly_trend, v_revenue_by_category, v_top_products, v_city_performance, v_customer_segments, v_seasonal_performance, v_mom_growth, v_discount_impact
- Data quality check framework (run_checks.py) with 13 rules
- Test suite: test_etl_pipeline.py (8 tests) + test_data_quality.py (5 tests)
- Power BI Dashboard — 4 pages, 19 visuals
- GitHub Actions CI workflow (run_etl_smoke.yml)
- Complete V2 documentation and log files

### Power BI Pages
- Executive Overview (5 visuals)
- Sales Trends (4 visuals)
- Product Performance (4 visuals)
- Customer & City Analysis (6 visuals)

### Fixed
- ROUND() type error — cast to ::NUMERIC in all views
- load_warehouse.py missing main block
- Database name configuration error

### Known Issues
- order_day column not loaded into fact_sales — workaround: use dim_date[day_of_week]
- Power BI requires CSV export (cannot connect directly to Mac PostgreSQL from Windows)