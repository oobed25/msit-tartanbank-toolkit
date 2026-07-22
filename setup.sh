#!bin/bash
mkdir -p data reports secrets src
echo "folders created: data/, reports/, secrets/,src/"

if [ -f "data/transactions.csv" ];then
echo "data/transactions.csv found"
else
echo "data/transactions.csv not found"
fi

tail -n+2 data/transactions.csv | wc -l
cut -d ',' -f2 data/transactions.csv | tail -n+2 | sort | uniq -c
cut -d ',' -f1 data/transactions.csv | tail -n+2 | sort | uniq | wc -l
