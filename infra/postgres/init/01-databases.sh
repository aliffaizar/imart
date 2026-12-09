#!/bin/sh
# Dijalankan sekali oleh image postgres saat volume data masih kosong.
# Membuat database aplikasi dan database Keycloak, masing-masing dengan user sendiri.
set -eu

create_db() {
  psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d postgres \
    -v name="$1" -v password="$2" <<'SQL'
CREATE ROLE :"name" LOGIN PASSWORD :'password';
CREATE DATABASE :"name" OWNER :"name";
SQL
}

create_db imart "$IMART_DB_PASSWORD"
create_db keycloak "$KEYCLOAK_DB_PASSWORD"
