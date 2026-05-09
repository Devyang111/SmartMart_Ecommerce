"""
SmartMart V2 — Master ETL Runner
Runs extract → transform → load in sequence
"""

import sys
import logging
from datetime import datetime

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    handlers=[
        logging.FileHandler(f"logs/etl_run_{datetime.now().strftime('%Y%m%d_%H%M%S')}.log"),
        logging.StreamHandler(sys.stdout)
    ]
)
log = logging.getLogger(__name__)

from extract.extract_csv import extract
from transform.clean import clean
from transform.enrich import enrich
from load.load_warehouse import load

def run_etl():
    log.info("=" * 60)
    log.info("SmartMart ETL Pipeline — Starting")
    log.info("=" * 60)

    try:
        # Step 1: Extract
        log.info("STEP 1 — Extract")
        df_raw = extract()
        log.info(f"  Extracted {len(df_raw)} rows")

        # Step 2: Clean
        log.info("STEP 2 — Clean")
        df_clean = clean(df_raw)
        log.info(f"  Clean shape: {df_clean.shape}")

        # Step 3: Enrich
        log.info("STEP 3 — Enrich")
        df_curated = enrich(df_clean)
        log.info(f"  Curated shape: {df_curated.shape}")

        # Step 4: Load
        log.info("STEP 4 — Load to warehouse")
        load(df_curated)
        log.info("  Load complete")

        log.info("=" * 60)
        log.info("ETL Pipeline — COMPLETED SUCCESSFULLY")
        log.info("=" * 60)

    except Exception as e:
        log.error(f"ETL Pipeline FAILED: {e}")
        sys.exit(1)

if __name__ == "__main__":
    run_etl()