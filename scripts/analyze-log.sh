#!/usr/bin/env bash

logfile="logs/database.log"
reportdir="reports"
report="$reportdir/errors.txt"

mkdir -p "$reportdir"

# Check för att kolla om loggfilen hittas och kan läsas 
if [ ! -f "$logfile" ]; then
	echo "Fel: loggilen $logfile hittades inte" >&2
	exit 1
elif [ ! -r "$logfile" ]; then
	echo "Fel: loggfilen $logfile kan inte läsas" >&2
	exit 1
fi

grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" > "$report"

# Räknar antal loggade felmeddelanden
count=$(wc -l < "$report")
echo "Hittade $count fel. Rapport: $report"
