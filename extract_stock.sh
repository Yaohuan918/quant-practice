#!/bin/bash
# Usage: ./extract_stock.sh SYMBOL
# Wide CSV: col1=Date; other columns=tickers (e.g., SP500, TSLA, V, AMD, COST)

set -euo pipefail

sym="${1:-}"
if [ -z "$sym" ]; then
  echo "Usage: $0 SYMBOL"
  exit 1
fi

# Find the column index of the ticker in the header
col=$(awk -F, -v s="$sym" 'NR==1 { for (i=1;i<=NF;i++) if ($i==s) print i }' stock_data.csv)

if [ -z "$col" ]; then
  echo "Symbol '$sym' not found in header. Available columns:"
  head -1 stock_data.csv | tr ',' '\n' | sed 's/^/  - /'
  exit 1
fi

out="data_${sym}.csv"
# Extract Date (col 1) and the chosen column; keep a CSV with header
awk -F, -v c="$col" 'BEGIN{OFS=","} NR==1{print $1,$c; next} {print $1,$c}' stock_data.csv > "$out"

echo "Saved $out with $(( $(wc -l < "$out") - 1 )) data rows"
