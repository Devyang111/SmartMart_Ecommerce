# SmartMart V2 — Logbook

---

## 2025-04-27 — ETL Pipeline Development

### Session Notes
- Designed ETL structure: extract → clean → enrich → load
- Built all 4 Python modules
- enrich.py adds 9 analytical columns including season, discount_band, order_tier
- load_warehouse.py creates 4 dimension tables + 1 fact table

### Decisions Made
- Used flat folder structure instead of nested subfolders for simplicity
- Kept sales_clean.csv as input (already cleaned in V1) — skipped re-cleaning
- Used SQLAlchemy for database connection (more Pythonic than raw psycopg2)

---

## 2025-04-28 — Star Schema Load

### Session Notes
- Ran enrich.py successfully — 185,950 rows enriched
- Ran load_warehouse.py — all 5 tables loaded
- dim_product: 19 rows
- dim_customer: 60 rows
- dim_date: 366 rows
- dim_city: 5 rows
- fact_sales: 185,950 rows
- Created 9 warehouse views in PgAdmin

### Issues Fixed
- load_warehouse.py had no main block — added if __name__ block
- Database name was wrong — changed to shreyashnivagune
- ROUND() type error in views SQL — cast to ::NUMERIC

---

## 2025-05-03 — Power BI Dashboard

### Session Notes
- Power BI Desktop on Windows — could not connect directly to Mac PostgreSQL
- Exported 5 tables to CSV — loaded into Power BI
- Set up 3 model relationships
- Built 4 dashboard pages with 19 total visuals
- Most impressive visuals: Treemap, Scatter plot, Matrix heatmap
- Map visual didn't work — replaced with Treemap for city analysis

### Dashboard Pages Built
1. Executive Overview — KPI cards + monthly trend + category chart
2. Sales Trends — Area chart + Waterfall + Season donut + Quarter column
3. Product Performance — Treemap + Top 10 bar + Scatter + Bottom 5
4. Customer & City — Gender donut + Age bar + Heatmap matrix + City visuals