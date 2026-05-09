task_id,task_name,category,hours_spent,date,notes
T001,V2 architecture design,Design,1.0,2025-04-27,Designed star schema and ETL pipeline structure
T002,extract_csv.py development,ETL,0.5,2025-04-27,Built extract module with schema validation
T003,clean.py development,ETL,0.5,2025-04-27,Built clean module with decimal and date fixes
T004,enrich.py development,ETL,1.0,2025-04-27,Built enrich module with 9 derived columns
T005,load_warehouse.py development,ETL,1.0,2025-04-27,Built load module for all dimension and fact tables
T006,run_etl.py master runner,ETL,0.5,2025-04-27,Built orchestration script
T007,Star schema SQL — dimensions,Database,0.5,2025-04-27,Created dim_product dim_customer dim_date dim_city
T008,Star schema SQL — fact_sales,Database,0.5,2025-04-27,Created fact_sales with indexes
T009,Data quality checks,DQ,1.0,2025-04-27,Built run_checks.py with 13 DQ rules
T010,ETL pipeline execution,ETL,0.5,2025-04-28,Ran enrich.py and load_warehouse.py successfully
T011,Star schema load verification,Database,0.5,2025-04-28,Verified all 5 tables loaded correctly
T012,Warehouse views creation,Database,1.0,2025-04-28,Created 9 semantic layer views
T013,Power BI connection setup,BI,0.5,2025-05-03,Connected Power BI to PostgreSQL via CSV export
T014,Power BI — Executive Overview,BI,1.0,2025-05-03,Built 5 visuals on page 1
T015,Power BI — Sales Trends,BI,1.0,2025-05-03,Built 4 visuals on page 2
T016,Power BI — Product Performance,BI,1.0,2025-05-03,Built 4 visuals on page 3
T017,Power BI — Customer & City,BI,1.5,2025-05-03,Built 6 visuals on page 4
T018,Dashboard fixes and polish,BI,0.5,2025-05-03,Fixed category chart and order count
T019,V2 documentation,Documentation,1.5,2025-04-28,Created all V2 log files and data dictionary
T020,Test suite development,Testing,1.0,2025-04-28,Created test_etl_pipeline.py and test_data_quality.py
TOTAL,,,16.0,,Total hours spent on V2