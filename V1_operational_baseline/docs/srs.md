# SmartMart V1 — Software Requirements Specification (SRS)

## 1. Project Overview
SmartMart is an e-commerce order and inventory analytics system.
V1 establishes the operational baseline using a PostgreSQL flat table
and manual SQL reporting.

## 2. Scope
- Store and query sales transaction data
- Generate basic business reports via SQL
- Serve as the foundation for V2 analytics modernisation

## 3. Functional Requirements

### 3.1 Data Storage
- System shall store all sales transactions in a PostgreSQL database
- Each record shall contain order, product, customer, and discount information

### 3.2 Reporting
- System shall support revenue reporting by category, product, city, and time period
- System shall support customer demographic analysis by gender and age range
- System shall support discount impact analysis

### 3.3 Data Import
- System shall accept CSV data imports via PostgreSQL COPY command
- System shall handle locale-specific decimal formatting (comma separators)

## 4. Non-Functional Requirements
- Database: PostgreSQL 18
- Query response time: < 5 seconds for aggregate queries on 185,950 rows
- All reports reproducible via SQL scripts in `/db/`

## 5. Limitations (V1)
- No real-time data ingestion
- No dashboard or visualisation layer
- No normalised schema (flat table design)
- No KPI tracking or alerting
- Manual reporting only

## 6. Data Dictionary

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| Order ID | TEXT | 1001 | Not enforced as unique in V1 |
| Product | TEXT | Macbook Pro Laptop | Free text |
| Quantity Ordered | INT | 2 | Units per line item |
| Price Each | FLOAT | 1700.00 | Unit price in USD |
| Order Date | TIMESTAMP | 2019-01-15 10:30:00 | UTC |
| Customer Shipping Address | TEXT | 123 Main St | Full address |
| City Store | TEXT | Dallas | One of 5 cities |
| Category | TEXT | Laptop | One of 9 categories |
| Customer Gender | TEXT | Female | Male / Female |
| Customer Age Range | TEXT | 26-30 | 6 age brackets |
| Discount | FLOAT | 0.18 | 0.0 = no discount, 0.30 = 30% |

## 7. V2 Upgrade Path
See `/docs/workflows.md` for the V1 → V2 modernisation plan.