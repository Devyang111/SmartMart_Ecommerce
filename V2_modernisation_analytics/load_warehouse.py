"""
SmartMart V2 — Load
Loads curated data into PostgreSQL star schema
"""

import pandas as pd
from sqlalchemy import create_engine

DB_CONFIG = {
    "host":     "localhost",
    "port":     5433,
    "dbname":   "shreyashnivagune",
    "user":     "shreyashnivagune",
    "password": "smartmart123",
}

def get_engine():
    url = (
        f"postgresql+psycopg2://{DB_CONFIG['user']}:{DB_CONFIG['password']}"
        f"@{DB_CONFIG['host']}:{DB_CONFIG['port']}/{DB_CONFIG['dbname']}"
    )
    return create_engine(url)

def load(df: pd.DataFrame):
    engine = get_engine()

    # ── dim_product ─────────────────────────────────────────
    dim_product = df[["Product", "Category", "Price Each"]].drop_duplicates("Product").rename(
        columns={"Product": "product_name", "Category": "category", "Price Each": "unit_price"}
    )
    dim_product["product_id"] = range(1, len(dim_product) + 1)
    dim_product.to_sql("dim_product", engine, if_exists="replace", index=False)
    print(f"[Load] dim_product: {len(dim_product)} rows")

    # ── dim_customer ─────────────────────────────────────────
    dim_customer = df[["Customer Gender", "Customer Age Range", "City Store"]].drop_duplicates().rename(
        columns={"Customer Gender": "gender", "Customer Age Range": "age_range", "City Store": "city_store"}
    )
    dim_customer["customer_id"] = range(1, len(dim_customer) + 1)
    dim_customer.to_sql("dim_customer", engine, if_exists="replace", index=False)
    print(f"[Load] dim_customer: {len(dim_customer)} rows")

    # ── dim_date ─────────────────────────────────────────────
    dates = df["Order Date"].dt.normalize().drop_duplicates().sort_values()
    dim_date = pd.DataFrame({
        "date":        dates.values,
        "day":         dates.dt.day.values,
        "month":       dates.dt.month.values,
        "month_name":  dates.dt.month_name().values,
        "quarter":     dates.dt.quarter.values,
        "year":        dates.dt.year.values,
        "day_of_week": dates.dt.day_name().values,
        "week":        dates.dt.isocalendar().week.values,
    })
    dim_date["date_id"] = range(1, len(dim_date) + 1)
    dim_date.to_sql("dim_date", engine, if_exists="replace", index=False)
    print(f"[Load] dim_date: {len(dim_date)} rows")

    # ── dim_city ─────────────────────────────────────────────
    dim_city = df[["City Store"]].drop_duplicates().rename(columns={"City Store": "city_name"})
    dim_city["city_id"] = range(1, len(dim_city) + 1)
    dim_city.to_sql("dim_city", engine, if_exists="replace", index=False)
    print(f"[Load] dim_city: {len(dim_city)} rows")

    # ── fact_sales ───────────────────────────────────────────
    fact = df[[
        "Order ID", "Product", "Customer Gender", "Customer Age Range",
        "City Store", "Order Date", "Quantity Ordered", "Price Each",
        "Discount", "line_total", "discount_amt", "order_month",
        "order_quarter", "season", "discount_band", "order_tier"
    ]].rename(columns={
        "Order ID":           "order_id",
        "Product":            "product_name",
        "Customer Gender":    "gender",
        "Customer Age Range": "age_range",
        "City Store":         "city_store",
        "Order Date":         "order_date",
        "Quantity Ordered":   "quantity_ordered",
        "Price Each":         "price_each",
        "Discount":           "discount",
    })
    fact.to_sql("fact_sales", engine, if_exists="replace", index=False)
    print(f"[Load] fact_sales: {len(fact)} rows")


# ── Run directly ─────────────────────────────────────────────
if __name__ == "__main__":
    from enrich import enrich

    print("📂 Loading sales_clean.csv ...")
    df = pd.read_csv("sales_clean.csv")
    print(f"   Loaded {len(df)} rows")

    print("⚙️  Enriching ...")
    df = enrich(df)

    print("📤 Loading to PostgreSQL ...")
    load(df)

    print("\n✅ Warehouse load complete!")
    print("   Tables created: dim_product, dim_customer, dim_date, dim_city, fact_sales")