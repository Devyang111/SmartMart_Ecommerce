# SmartMart V1 — Logbook

## Purpose
Daily notes and observations during V1 development.

---

## 2025-04-26 — Day 1 (V1 Complete)

### Morning Session
- Started PostgreSQL setup using Homebrew — failed due to port conflicts
- Switched to Postgres.app — much cleaner installation
- PostgreSQL 18 running on port 5433

### Issues Encountered
- Port 5432 already in use by old PostgreSQL installation
- Forgot PostgreSQL password — resolved by editing pg_hba.conf trust settings
- European decimal format in CSV (600,00) caused COPY command to fail
- Thousands separator in Price Each (1.700.00) caused type conversion errors

### Solutions Applied
- Used Postgres.app instead of Homebrew PostgreSQL
- Set new password via ALTER USER command
- Fixed decimal issues using Python regex before import
- Imported all columns as TEXT, cast in queries

### Data Import
- Table: smartmart_data
- Database: shreyashnivagune
- Rows imported: 185,950
- Import method: PostgreSQL COPY command

### SQL Analysis
- Ran 6 analysis queries — all returned expected results
- Total revenue confirmed at ~$263M
- Top product: Macbook Pro Laptop ($61.4M)
- Top city: Dallas ($54.1M)
- Female customers outspend males across all age groups

### End of Day
- V1 fully complete
- All SQL files created and documented
- Ready to begin V2 ETL pipeline