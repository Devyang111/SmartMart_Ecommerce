# SmartMart V1 — Entity Relationship Diagram

## Overview
V1 uses a **flat table design** (single table) for simplicity.
All sales data is stored in `smartmart_data` with no foreign keys.
V2 will normalize this into a star schema.

## Table: smartmart_data

| Column | Type | Description |
|--------|------|-------------|
| Order ID | TEXT | Unique order identifier |
| Product | TEXT | Product name |
| Quantity Ordered | TEXT (INT) | Number of units ordered |
| Price Each | TEXT (FLOAT) | Unit price |
| Order Date | TEXT (TIMESTAMP) | Date and time of order |
| Customer Shipping Address | TEXT | Full shipping address |
| City Store | TEXT | City where order was placed |
| Category | TEXT | Product category |
| Customer Gender | TEXT | Customer gender (Male/Female) |
| Customer Age Range | TEXT | Age bracket (18-20, 21-25, 26-30, 31-40, 41-50, +50) |
| Discount | TEXT (FLOAT) | Discount rate applied (0.0 to 0.30) |

## Derived Fields (computed in queries/views)
- **line_total** = Quantity Ordered × Price Each × (1 - Discount)
- **order_month** = YYYY-MM extracted from Order Date
- **discount_band** = Bucketed discount range

## Data Stats (V1 Load)
- Total rows: 185,950
- Date range: January 2019 – January 2020
- Cities: Dallas, New York City, Los Angeles, San Francisco, Boston
- Categories: Laptop, Phone, Monitor, Headphones, TV, Cable, Machine, Dryer, Batteries

## V2 Plan — Star Schema
```
FactSales
├── DimProduct (product_id, name, category, price)
├── DimCustomer (customer_id, gender, age_range, city)
└── DimDate (date_id, date, month, quarter, year, day_of_week)
```