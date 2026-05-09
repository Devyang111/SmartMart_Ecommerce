"""
SmartMart V2 — Tests: ETL Pipeline
"""

import pandas as pd
import pytest
import sys
sys.path.insert(0, "..")

from etl.transform.clean import clean
from etl.transform.enrich import enrich

# ── Sample test data ─────────────────────────────────────────
SAMPLE = pd.DataFrame({
    "Order ID":                  ["1001", "1002", "1003"],
    "Product":                   ["Macbook Pro Laptop", "iPhone", "USB-C Cable"],
    "Quantity Ordered":          ["1", "2", "5"],
    "Price Each":                ["1700,00", "700.00", "11.99"],
    "Order Date":                ["2019-01-15 10:30:00", "2019-02-01 11:00:00", "2019-03-10 09:00:00"],
    "Customer Shipping Address": ["123 Main St", "456 Oak Ave", "789 Pine Rd"],
    "City Store":                ["Dallas", "New York City", "Los Angeles"],
    "Category":                  ["Laptop", "Phone", "Cable"],
    "Customer Gender":           ["Female", "Male", "Female"],
    "Customer Age Range":        ["26-30", "21-25", "31-40"],
    "Discount":                  ["0,18", "0.21", "0.05"],
})

# ── Clean tests ──────────────────────────────────────────────
def test_clean_fixes_comma_decimal():
    df = clean(SAMPLE.copy())
    assert df["Price Each"].iloc[0] == 1700.0

def test_clean_fixes_discount_comma():
    df = clean(SAMPLE.copy())
    assert df["Discount"].iloc[0] == 0.18

def test_clean_quantity_is_int():
    df = clean(SAMPLE.copy())
    assert df["Quantity Ordered"].dtype == int

def test_clean_order_date_is_datetime():
    df = clean(SAMPLE.copy())
    assert pd.api.types.is_datetime64_any_dtype(df["Order Date"])

def test_clean_no_nulls_in_key_columns():
    df = clean(SAMPLE.copy())
    assert df["Order ID"].isnull().sum() == 0
    assert df["Order Date"].isnull().sum() == 0

# ── Enrich tests ─────────────────────────────────────────────
def test_enrich_adds_line_total():
    df = clean(SAMPLE.copy())
    df = enrich(df)
    assert "line_total" in df.columns
    assert df["line_total"].iloc[0] == pytest.approx(1700 * 1 * (1 - 0.18), rel=1e-3)

def test_enrich_adds_season():
    df = clean(SAMPLE.copy())
    df = enrich(df)
    assert "season" in df.columns
    assert df["season"].iloc[0] == "Winter"  # January

def test_enrich_adds_discount_band():
    df = clean(SAMPLE.copy())
    df = enrich(df)
    assert "discount_band" in df.columns
    assert df["discount_band"].iloc[0] == "11-20%"

def test_enrich_adds_order_month():
    df = clean(SAMPLE.copy())
    df = enrich(df)
    assert "order_month" in df.columns
    assert df["order_month"].iloc[0] == "2019-01"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])