# SmartMart V2 — Risk Log

| ID | Risk Description | Likelihood | Impact | Status | Resolution |
|----|-----------------|-----------|--------|--------|-----------|
| R001 | ETL script file path errors | High | Medium | ✅ Resolved | Fixed paths to use flat folder structure |
| R002 | Database name mismatch | Medium | High | ✅ Resolved | Changed dbname from SmartMart_Ecommerce to shreyashnivagune |
| R003 | Python command not found on Mac | Medium | Medium | ✅ Resolved | Used python3 instead of python |
| R004 | load_warehouse.py missing main block | High | High | ✅ Resolved | Added if __name__ == "__main__" block |
| R005 | ROUND function type error in PostgreSQL | Medium | Medium | ✅ Resolved | Cast all values to ::NUMERIC before ROUND |
| R006 | Power BI cannot connect to local PostgreSQL | High | High | ✅ Resolved | Exported tables to CSV and loaded in Power BI |
| R007 | Map visual not working in Power BI | Medium | Low | ✅ Resolved | Replaced with Treemap visual |
| R008 | order_day column missing from fact_sales | Low | Low | ⚠️ Open | Use dim_date[day_of_week] via relationship |
| R009 | Power BI Mac compatibility | High | High | ✅ Mitigated | Used Windows machine for Power BI Desktop |
| R010 | Large CSV files in GitHub repo | Medium | Medium | ✅ Mitigated | .gitignore excludes CSV files |