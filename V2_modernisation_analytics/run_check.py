"""
SmartMart V2 — Data Quality Checks
Validates data after ETL before loading to warehouse
"""

import pandas as pd

def run_checks(df: pd.DataFrame) -> bool:
    errors = []
    warnings = []

    print("\n" + "="*50)
    print("SmartMart — Data Quality Checks")
    print("="*50)

    # ── COMPLETENESS ────────────────────────────────────────
    print("\n[1] Completeness Checks")
    for col in ["Order ID", "Product", "Order Date", "Price Each", "Quantity Ordered"]:
        null_count = df[col].isnull().sum()
        if null_count > 0:
            errors.append(f"NULL values in {col}: {null_count}")
            print(f"  ❌ {col}: {null_count} nulls")
        else:
            print(f"  ✅ {col}: no nulls")

    # ── VALIDITY ────────────────────────────────────────────
    print("\n[2] Validity Checks")

    # Price > 0
    invalid_price = (df["Price Each"] <= 0).sum()
    if invalid_price > 0:
        errors.append(f"Invalid price (<=0): {invalid_price} rows")
        print(f"  ❌ Price Each <= 0: {invalid_price} rows")
    else:
        print(f"  ✅ All prices > 0")

    # Quantity > 0
    invalid_qty = (df["Quantity Ordered"] <= 0).sum()
    if invalid_qty > 0:
        errors.append(f"Invalid quantity (<=0): {invalid_qty} rows")
        print(f"  ❌ Quantity <= 0: {invalid_qty} rows")
    else:
        print(f"  ✅ All quantities > 0")

    # Discount between 0 and 1
    invalid_discount = ((df["Discount"] < 0) | (df["Discount"] > 1)).sum()
    if invalid_discount > 0:
        errors.append(f"Invalid discount (outside 0-1): {invalid_discount} rows")
        print(f"  ❌ Discount out of range: {invalid_discount} rows")
    else:
        print(f"  ✅ All discounts in range 0-1")

    # ── CONSISTENCY ─────────────────────────────────────────
    print("\n[3] Consistency Checks")

    # Valid cities
    valid_cities = {"Dallas", "New York City", "Los Angeles", "San Francisco", "Boston"}
    invalid_cities = (~df["City Store"].isin(valid_cities)).sum()
    if invalid_cities > 0:
        warnings.append(f"Unexpected city values: {invalid_cities} rows")
        print(f"  ⚠️  Unknown cities: {invalid_cities} rows")
    else:
        print(f"  ✅ All cities valid")

    # Valid gender
    valid_genders = {"Male", "Female"}
    invalid_genders = (~df["Customer Gender"].isin(valid_genders)).sum()
    if invalid_genders > 0:
        warnings.append(f"Unexpected gender values: {invalid_genders} rows")
        print(f"  ⚠️  Unknown genders: {invalid_genders} rows")
    else:
        print(f"  ✅ All genders valid")

    # ── SUMMARY ─────────────────────────────────────────────
    print("\n" + "="*50)
    print(f"RESULT: {len(errors)} errors, {len(warnings)} warnings")
    if errors:
        print("ERRORS:")
        for e in errors: print(f"  - {e}")
    if warnings:
        print("WARNINGS:")
        for w in warnings: print(f"  - {w}")
    print("="*50 + "\n")

    return len(errors) == 0


if __name__ == "__main__":
    df = pd.read_csv("data/staged/sales_staged.csv")
    passed = run_checks(df)
    exit(0 if passed else 1)