import pandas as pd

# 1. Load the dataset
file_path = r"data\raw\DataCoSupplyChainDataset.csv"
df = pd.read_csv(file_path, encoding="latin1")

print("Dataset shape:", df.shape)

# 2. Analyze business categories
business_columns = [
    "Order Status",
    "Delivery Status",
    "Shipping Mode",
    "Customer Segment",
    "Market",
    "Late_delivery_risk"
]

for column in business_columns:
    print(f"\n--- {column} ---")
    print(df[column].value_counts(dropna=False))

# 3. Check delivery risk consistency
print("\n--- DELIVERY RISK CONSISTENCY ---")

is_late = (
    df["Days for shipping (real)"] >
    df["Days for shipment (scheduled)"]
)

print(
    pd.crosstab(
        is_late,
        df["Late_delivery_risk"],
        margins=True
    )
)

# 4. Analyze date ranges
date_columns = [
    "order date (DateOrders)",
    "shipping date (DateOrders)"
]

for column in date_columns:
    dates = pd.to_datetime(
        df[column],
        format="%m/%d/%Y %H:%M",
        errors="coerce"
    )

    print(f"\n--- {column} ---")
    print("Minimum:", dates.min())
    print("Maximum:", dates.max())
    print("Invalid dates:", dates.isna().sum())


# === INVESTIGATE DELIVERY ANOMALIES ===
print("\n--- DELIVERY STATUS VS LATE CONDITION ---")

print(
    pd.crosstab(
        df["Delivery Status"],
        is_late,
        margins=True
    )
)

print("\n--- DELIVERY STATUS VS RISK ---")

print(
    pd.crosstab(
        df["Delivery Status"],
        df["Late_delivery_risk"],
        margins=True
    )
)

print("\n--- SAMPLE OF 10 ANOMALOUS ROWS ---")

anomalies = df[
    is_late & (df["Late_delivery_risk"] == 0)
]

print(
    anomalies[
        [
            "Order Id",
            "Order Item Id",
            "Delivery Status",
            "Days for shipping (real)",
            "Days for shipment (scheduled)",
            "Late_delivery_risk"
        ]
    ].head(10).to_string(index=False)
)

print("\nTotal anomalies:", len(anomalies))
