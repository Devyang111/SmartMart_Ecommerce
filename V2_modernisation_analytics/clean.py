"""
SmartMart V2 — Transform: Clean
Fixes data type issues from the raw CSV
"""

import pandas as pd
import re

def clean_number(val):
    """Handle European decimals (600,00) and thousands separators (1.700.00)"""
    val = str(val).strip()
    val = re.sub(r'\.(?=\d{3})', '', val)   # Remove thousands separator
    val = val.replace(',', '.')              # Fix decimal comma
    try:
        return float(val)
    except:
        return None

def clean(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()

    # Fix numeric columns
    df["Price Each"]       = df["Price Each"].apply(clean_number)
    df["Discount"]         = df["Discount"].apply(clean_number)
    df["Quantity Ordered"] = pd.to_numeric(df["Quantity Ordered"], errors="coerce").fillna(0).astype(int)

    # Fix date
    df["Order Date"] = pd.to_datetime(df["Order Date"], errors="coerce")

    # Drop rows with null Order ID or Order Date
    before = len(df)
    df.dropna(subset=["Order ID", "Order Date"], inplace=True)
    dropped = before - len(df)
    if dropped > 0:
        print(f"[Clean] Dropped {dropped} rows with null Order ID or Date")

    # Strip whitespace from text columns
    for col in ["Product", "City Store", "Category", "Customer Gender", "Customer Age Range"]:
        df[col] = df[col].str.strip()

    # Save staged file
    df.to_csv("data/staged/sales_staged.csv", index=False)
    print(f"[Clean] Saved {len(df)} rows to data/staged/sales_staged.csv")

    return df