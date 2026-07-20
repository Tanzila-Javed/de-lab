#!/bin/bash

URL="https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv"

curl -L "$URL" -o titanic.csv

echo "Total Rows:"

wc -l < titanic.csv

echo 
echo "Passeneger Count By Class:"

cut -d',' -f3 titanic.csv | tail -n +2 | sort | uniq -c | sort -rn 
