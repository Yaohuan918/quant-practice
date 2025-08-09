#!/bin/bash
set -euo pipefail
sym="${1:-SP500}"
./extract_stock.sh "$sym"
python3 analyze_stock.py "$sym"
