#!/usr/bin/env bash

# Om inget argument anges, används logs/database.log
logfile="${1:-logs/database.log}"

reportdir="reports"
report="$reportdir/errors.txt"

# Check för att kolla om loggfilen hittas och kan läsas 
if [ ! -f "$logfile" ]; then
	echo "Fel: loggfilen $logfile hittades inte" >&2
	exit 1
elif [ ! -r "$logfile" ]; then
	echo "Fel: loggfilen $logfile kan inte läsas" >&2
	exit 1
fi

mkdir -p "reportdir"

grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" > "$report"

# Räknar antal loggade felmeddelanden
count=$(wc -l < "$report")
echo "Hittade $count fel. Rapport: $report"


