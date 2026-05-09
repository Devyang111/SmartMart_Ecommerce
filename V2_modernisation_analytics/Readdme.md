# SmartMart E-Commerce — Order & Inventory Analytics Suite

> V1 Operational Baseline → V2 Modern Analytics Transformation

## Project Summary
SmartMart is a full-stack e-commerce analytics project built on real sales transaction data.
It demonstrates a complete data engineering journey from a flat SQL table to a star schema
data warehouse with Power BI dashboards and Python ETL pipelines.

## Dataset
- **Source:** Sales_Product_Ecommerce.csv
- **Rows:** 185,950 transactions
- **Period:** January 2019 – January 2020
- **Cities:** Dallas, New York City, Los Angeles, San Francisco, Boston
- **Categories:** Laptop, Phone, Monitor, Headphones, TV, Cable, Machine, Dryer, Batteries

## Architecture
```
Raw CSV → Python ETL → PostgreSQL Star Schema → Power BI Dashboards
```

## Key Results (V1)
| Metric | Value |
|--------|-------|
| Total Revenue | ~$263M |
| Best Month | December 2019 ($35.3M) |
| Top Product | Macbook Pro Laptop ($61.4M) |
| Top Category | Laptop ($92.6M) |
| Top City | Dallas ($54.1M) |
| Top Segment | Female, 26-30 |

## Versions
| Version | Description | Status |
|---------|-------------|--------|
| V1 | Flat table, manual SQL reporting | ✅ Complete |
| V2 | Star schema, ETL pipeline, Power BI | 🔄 In Progress |

## Quick Start
See `INSTALL_STEPS.md` for full setup instructions.

## Folder Structure
See `REFERENCE_FILE_STRUCTURE.md` for complete project layout.