#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-true}"

if [[ $value != true && $value != false ]]; then
    echo "Ogiltigt värde: $value" >&2
    exit 1
fi

if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then 
    echo "Kan inte läsa filen: $config" >&2
    exit 1
fi

count=$(grep -c '^backup_enabled=' "$config")
if [[ "$count" -ne 1 ]]; then
    echo "Förväntade exakt en backup_enabled-rad, hittade $count" >&2
    exit 1
fi

if grep -Fxq "backup_enabled=$value" "$config"; then
    echo "Konfigurerad, ingen ändring behövs"
    exit 0
fi

mkdir -p backups || exit 1
sed -i.bak "s/^backup_enabled=.*/backup_enabled=$value/" "$config" || exit 1

mv "$config.bak" backups/database-before.conf || exit 1

grep '^backup_enabled=' "$config"
