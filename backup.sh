#!/usr/bin/env bash
# Backs up a website: virtual host, files and MySQL database.
# Usage: ./backup.sh env.shop
set -euo pipefail

# shellcheck source=/dev/null
source "${1:?Usage: $0 <settings file>}"

today=$(date +%Y-%m-%d)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir -p "$destination_backup"
MYSQL_PWD="$db_pwd" mysqldump -u "$db_login" "$dbname" > "$work/$dbname.sql"

archive="$destination_backup/backup_${FQDN}_${today}.tar.gz"
tar -czf "$archive" -C / "${vhost#/}" "${website_files#/}" -C "$work" "$dbname.sql"
echo "Backup saved to $archive"
