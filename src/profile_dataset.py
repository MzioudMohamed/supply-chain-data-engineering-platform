from pathlib import Path
import pandas as pd

file_path = r"data\raw\DataCoSupplyChainDataset.csv"
df = pd.read_csv(file_path, encoding="latin1")

report = []

report.append("=== DATASET PROFILE ===")
report.append(f"Rows: {len(df):,}")
report.append(f"Columns: {len(df.columns)}")
report.append(f"Duplicate rows: {df.duplicated().sum():,}")
report.append(f"Memory usage: {df.memory_usage(deep=True).sum() / 1024**2:.2f} MB")

report.append("\n=== COLUMN TYPES ===")
report.append(df.dtypes.to_string())

report.append("\n=== MISSING VALUES ===")
missing = df.isnull().sum()
missing = missing[missing > 0].sort_values(ascending=False)
report.append(missing.to_string() if not missing.empty else "No missing values")

report.append("\n=== DISTINCT VALUES ===")
report.append(df.nunique().to_string())

output = "\n".join(report)

Path("dataset_profile.txt").write_text(output, encoding="utf-8")

print(output)
print("\nRapport enregistré dans dataset_profile.txt")
