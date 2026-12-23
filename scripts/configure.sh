#!/usr/bin/env bash

config="config/database.conf"

mkdir -p backups || exit 1

if grep -Fxq 'backup_enabled=true' "$config"; then
    echo "Konfigurerad, ingen ändring behövs"
    exit 0
fi

sed -i.bak 's/^backup_enabled=.*/backup_enabled=true/' "$config" || exit 1

mv "$config.bak" backups/database-before.conf || exit 1

grep '^backup_enabled=' "$config"
