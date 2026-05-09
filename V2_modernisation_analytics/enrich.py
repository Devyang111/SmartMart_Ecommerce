"""
SmartMart V2 — Transform: Enrich
Adds derived columns for analytics
"""

import pandas as pd

def enrich(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()

    # Fix types in case they came in as strings
    df["Quantity Ordered"] = pd.to_numeric(df["Quantity Ordered"], errors="coerce").fillna(0).astype(int)
    df["Price Each"]       = pd.to_numeric(df["Price Each"], errors="coerce").fillna(0)
    df["Discount"]         = pd.to_numeric(df["Discount"], errors="coerce").fillna(0)
    df["Order Date"]       = pd.to_datetime(df["Order Date"], errors="coerce")

    # Derived financial columns
    df["line_total"]   = df["Quantity Ordered"] * df["Price Each"] * (1 - df["Discount"])
    df["discount_amt"] = df["Quantity Ordered"] * df["Price Each"] * df["Discount"]

    # Derived date columns
    df["order_month"]   = df["Order Date"].dt.to_period("M").astype(str)
    df["order_year"]    = df["Order Date"].dt.year
    df["order_quarter"] = "Q" + df["Order Date"].dt.quarter.astype(str)
    df["order_day"]     = df["Order Date"].dt.day_name()
    df["order_week"]    = df["Order Date"].dt.isocalendar().week.astype(int)

    # Season flag
    def get_season(month):
        if month in [12, 1, 2]:  return "Winter"
        elif month in [3, 4, 5]: return "Spring"
        elif month in [6, 7, 8]: return "Summer"
        else:                     return "Autumn"

    df["season"] = df["Order Date"].dt.month.apply(get_season)

    # Discount band
    def discount_band(d):
        if d == 0:       return "No Discount"
        elif d <= 0.10:  return "1-10%"
        elif d <= 0.20:  return "11-20%"
        elif d <= 0.30:  return "21-30%"
        else:            return "30%+"

    df["discount_band"] = df["Discount"].apply(discount_band)

    # Order value tier
    def order_tier(val):
        if val < 50:     return "Low"
        elif val < 500:  return "Medium"
        elif val < 2000: return "High"
        else:            return "Premium"

    df["order_tier"] = df["line_total"].apply(order_tier)

    return df


# ── Run directly ─────────────────────────────────────────────
if __name__ == "__main__":
    print("📂 Loading sales_clean.csv ...")
    df = pd.read_csv("sales_clean.csv")
    print(f"   Loaded {len(df)} rows")

    print("⚙️  Enriching data ...")
    df_enriched = enrich(df)

    # Save to same folder
    output_path = "sales_curated.csv"
    df_enriched.to_csv(output_path, index=False)

    print(f"✅ Saved {len(df_enriched)} rows to {output_path}")
    print(f"📋 Columns: {list(df_enriched.columns)}")
    print("\nSample:")
    print(df_enriched[["Order ID", "Product", "line_total", "order_month", "season", "discount_band", "order_tier"]].head())