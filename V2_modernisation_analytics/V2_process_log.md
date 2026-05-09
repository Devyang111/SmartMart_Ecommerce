# SmartMart V2 — Process Log

## Purpose
Tracks all significant actions, decisions, and outcomes during V2 development.

---

## Log Entries

### 2025-04-26 — V2 Kickoff
- **Action:** V1 baseline completed and tagged
- **Outcome:** 185,950 rows in smartmart_data, all 10 queries validated
- **Next:** Begin V2 ETL pipeline design

### 2025-04-26 — ETL Structure Created
- **Action:** Created extract/transform/load Python modules
- **Outcome:** run_etl.py orchestrates full pipeline
- **Next:** Test ETL on cleaned CSV

### 2025-04-26 — Star Schema Designed
- **Action:** Created fact_sales + dim_product, dim_customer, dim_date, dim_city
- **Outcome:** Schema SQL files created in warehouse/schema/
- **Next:** Run ETL and load warehouse tables

### 2025-04-26 — Data Quality Framework
- **Action:** Created run_checks.py with completeness, validity, consistency checks
- **Outcome:** 5 check categories covering all key columns
- **Next:** Integrate DQ checks into ETL pipeline

---

## Pending Items
- [ ] Run ETL pipeline end-to-end
- [ ] Load star schema tables
- [ ] Create Power BI dashboard
- [ ] Write V2_DQ_RULE_CATALOGUE.md
- [ ] Complete test suite