# SmartMart — Workflows & V1 → V2 Roadmap

## V1 Operational Workflow

```
Raw CSV (Sales_Product_Ecommerce.csv)
        │
        ▼
Python Cleaning (analysis.ipynb)
  - Fix comma decimals (600,00 → 600.00)
  - Parse dates
  - Validate data types
        │
        ▼
PostgreSQL Import (COPY command)
  - Table: smartmart_data (185,950 rows)
        │
        ▼
SQL Queries (sample_queries.sql)
  - Revenue by category
  - Monthly trends
  - Top products
  - City performance
  - Demographics
  - Discount analysis
        │
        ▼
CSV Exports (exports/)
  - sales_summary.csv
  - top_products.csv
```

## V1 Key Findings

| Metric | Value |
|--------|-------|
| Total Revenue | ~$263M |
| Best Month | December 2019 ($35.3M) |
| Top Product | Macbook Pro Laptop ($61.4M) |
| Top Category | Laptop ($92.6M) |
| Top City | Dallas ($54.1M) |
| Top Segment | Female, 26-30 |
| Discount Range | 0% – 30% |

## V2 Modernisation Plan

### Step 1 — ETL with Python (pandas)
- Add derived columns: profit margin %, month, quarter, customer type
- Enrich data: flag high-value orders, seasonal flags
- Output: clean enriched dataset

### Step 2 — Star Schema (PostgreSQL)
```
FactSales
├── dim_product  (product_id, name, category, unit_price)
├── dim_customer (customer_id, gender, age_range, city)
└── dim_date     (date_id, date, day, month, quarter, year, day_of_week)
```

### Step 3 — Reporting Views & KPIs
- Month-over-Month growth %
- Average Order Value trend
- Customer repeat rate
- Inventory reorder suggestions

### Step 4 — Power BI Dashboards
- Executive Overview (revenue, orders, profit, AOV)
- Sales Trends (MoM, seasonality, day-of-week)
- Product Performance (top vs slow movers)
- Customer Analytics (demographics, segments)
- Inventory Health (reorder alerts)

## Git Tags
- `v1-operational-baseline` → this folder
- `v2-analytics` → modernised version (coming soon)