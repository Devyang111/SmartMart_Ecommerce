# SmartMart — Architecture

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│  SOURCE                                                      │
│  Sales_Product_Ecommerce.csv (185,950 rows)                  │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│  ETL LAYER (Python / pandas)                                 │
│  - extract/extract_csv.py      → load raw CSV               │
│  - transform/clean.py          → fix decimals, parse dates  │
│  - transform/enrich.py         → add derived columns        │
│  - load/load_warehouse.py      → write to PostgreSQL        │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│  DATA WAREHOUSE (PostgreSQL 18)                              │
│                                                             │
│  Dimensions:                Facts:                          │
│  - dim_product               - fact_sales                   │
│  - dim_customer                                             │
│  - dim_date                                                 │
│  - dim_city                                                 │
│  - dim_category                                             │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│  SEMANTIC LAYER (SQL Views + Measures)                       │
│  - v_revenue_summary                                        │
│  - v_monthly_trend                                          │
│  - v_customer_segments                                      │
│  - v_product_performance                                    │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│  PRESENTATION LAYER                                          │
│  Power BI Dashboard (5 pages)                               │
│  - Executive Overview                                       │
│  - Sales Trends                                             │
│  - Product Performance                                      │
│  - Customer Analytics                                       │
│  - City & Store Analysis                                    │
└─────────────────────────────────────────────────────────────┘
```

## Star Schema Design

```
                    ┌─────────────┐
                    │  dim_date   │
                    │─────────────│
                    │ date_id PK  │
                    │ date        │
                    │ month       │
                    │ quarter     │
                    │ year        │
                    │ day_of_week │
                    └──────┬──────┘
                           │
┌─────────────┐    ┌───────┴──────┐    ┌──────────────┐
│ dim_product │    │  fact_sales  │    │ dim_customer  │
│─────────────│    │──────────────│    │──────────────│
│product_id PK├───►│ sale_id PK   │◄───┤customer_id PK│
│ name        │    │ date_id FK   │    │ gender        │
│ category    │    │ product_id FK│    │ age_range     │
│ unit_price  │    │ customer_id  │    │ city_store    │
└─────────────┘    │ city_id FK   │    └──────────────┘
                   │ quantity     │
┌─────────────┐    │ price_each   │
│  dim_city   │    │ discount     │
│─────────────│    │ line_total   │
│ city_id PK  ├───►│              │
│ city_name   │    └──────────────┘
└─────────────┘
```

## Data Flow
1. Raw CSV → `data/raw/`
2. Python ETL → `data/staged/` (cleaned) → `data/curated/` (enriched)
3. Load → PostgreSQL star schema
4. Power BI connects directly to PostgreSQL