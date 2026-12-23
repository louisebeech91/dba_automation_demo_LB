#!/usr/bin/env bash

config="config/database.conf"

mkdir -p backups || exit 1

sed -i.bak 's/^locg_level=.*/log_level=WARNING/' "$config" || exit 1
mv "$config.bak" backups/database-before.conf || exit 1

grep '^log_level=' "$config"

