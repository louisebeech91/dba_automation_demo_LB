#!/usr/bin/env bash

# Argument med standardvärde. Om inget argument anges, används logs/database.log
logfile="${1:-logs/database.log}"
report="reports/errors.txt"

# Check för att kolla om loggfilen hittas och kan läsas 
if [[ ! -f "$logfile" || ! -r "$logfile" ]]; then
	echo "Fel: loggfilen $logfile saknas eller kan inte läsas" >&2
	exit 1
fi

mkdir -p reports || exit 1

grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logfile" > "$report"
status=$?

# 0 = träffar, 1 = inga träffar (okej), större än 1 = fel
if [[ $status -gt 1 ]]; then
    echo "Fel: kunde inte söka i $logfile" >&2
    exit 1
fi

# Räknar antal loggade felmeddelanden
count=$(wc -l < "$report")
echo "Hittade $count fel. Rapport: $report"


