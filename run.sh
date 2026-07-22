#!/bin/bash

./setup.sh

if [ ! -f "data/transactions.csv" ]; then
    echo "ERROR: data/transactions.csv not found. Aborting."
    exit 1
fi


today=$(date +%F)
report_path="reports/report_${today}.txt"


python3 src/process.py data/transactions.csv "$report_path"

if [ $? -ne 0 ]; then
    echo "ERROR: process.py failed."
    exit 1
fi

txn_count=$(tail -n +2 data/transactions.csv | wc -l)
echo "Processed $txn_count transactions."

echo "Flagged withdrawals:"
grep -A 20 "Flagged Withdrawals" "$report_path" | tail -n +2

# 6. Final message
echo "Full report saved to $report_path"