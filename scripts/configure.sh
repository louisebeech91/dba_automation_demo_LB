#!/usr/bin/env bash

# Argument med standardvärden om inget annat anges
config="${1:-config/database.conf}"
value="${2:-true}"

# Tillåter endast värdena true och false
if [[ $value != true && $value != false ]]; then
    echo "Ogiltigt värde: $value" >&2
    exit 1
fi

# Checkar om filen finns, går att läsa och ändra
if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then 
    echo "Kan inte läsa filen: $config" >&2
    exit 1
fi

# Räknar rader med 'backup_enabled', ska finnas exakt en gång  
count=$(grep -c '^backup_enabled=' "$config")
if [[ "$count" -ne 1 ]]; then
    echo "Förväntade exakt en backup_enabled-rad, hittade $count" >&2
    exit 1
fi

# Inget ändras om värdet redan är rätt
if grep -Fxq "backup_enabled=$value" "$config"; then
    echo "Konfigurerad, ingen ändring behövs"
    exit 0
fi

# Ändra värdet; sed sparar originalet som .bak 
mkdir -p backups || exit 1
sed -i.bak "s/^backup_enabled=.*/backup_enabled=$value/" "$config" || exit 1

# Säkerhetskopian flyttas till backups/
mv "$config.bak" backups/database-before.conf || exit 1

# Visar resultatet
grep '^backup_enabled=' "$config"
