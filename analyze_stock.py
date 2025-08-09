import sys
import pandas as pd

if len(sys.argv) < 2:
    print("Usage: python3 analyze_stock.py SYMBOL")
    raise SystemExit(1)

sym = sys.argv[1]
src = f"data_{sym}.csv"

# Read the 2-column CSV: Date, Value
df = pd.read_csv(src)
# Ensure Date is datetime and sort just in case
df['Date'] = pd.to_datetime(df['Date'])
df = df.sort_values('Date')

# Compute simple daily returns on the value column (2nd col)
val_col = df.columns[1]
df['ret'] = df[val_col].pct_change()
df["vol20"] = df['ret'].rolling(20).std() * (252 ** 0.5)
print("\nRolling vol (20d, annualized) summary:")
print(df["vol20"].describe())

# Save enriched file
out_csv = f"{sym}_results.csv"
df.to_csv(out_csv, index=False)

# Print a quick stats summary to terminal
print(f"\n=== {sym} summary ===")
print(df[val_col].describe())
print("\nReturns summary:")
print(df['ret'].describe())
print(f"\nSaved {out_csv}")
