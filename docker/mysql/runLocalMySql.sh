#!/usr/bin/env zsh

set -euo pipefail

MYSQL_HOST="localhost"
MYSQL_PORT="3306"
MYSQL_ROOT_USER="root"
MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD}"

SQL_FILE_1="init/create_database.sql"
SQL_FILE_2="init/create_user.sql"
SQL_DATA="init/data.sql"

echo "Running SQL scripts as root against MySQL at ${MYSQL_HOST}:${MYSQL_PORT}..."

if ! command -v mysql >/dev/null 2>&1; then
  echo "Error: mysql client is not installed or not available on PATH."
  exit 1
fi

for file in "$SQL_FILE_1" "$SQL_FILE_2"; do
  if [ ! -f "$file" ]; then
    echo "Error: SQL file not found: $file"
    exit 1
  fi
done

echo "Running $SQL_FILE_1..."
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql \
  --host="$MYSQL_HOST" \
  --port="$MYSQL_PORT" \
  --user="$MYSQL_ROOT_USER" < "$SQL_FILE_1"

echo "Running $SQL_FILE_2..."
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql \
  --host="$MYSQL_HOST" \
  --port="$MYSQL_PORT" \
  --user="$MYSQL_ROOT_USER" < "$SQL_FILE_2"

echo "Running $SQL_DATA..."
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql \
  --host="$MYSQL_HOST" \
  --port="$MYSQL_PORT" \
  --user="$MYSQL_ROOT_USER" < "$SQL_DATA"

echo "SQL scripts completed successfully."
