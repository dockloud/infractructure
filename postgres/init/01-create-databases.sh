#!/bin/bash
set -e

AUTH_PASSWORD=$(tr -d '\r\n' < /run/secrets/auth_db_password)
DOCUMENT_PASSWORD=$(tr -d '\r\n' < /run/secrets/document_db_password)
LINK_PASSWORD=$(tr -d '\r\n' < /run/secrets/link_db_password)

psql -v ON_ERROR_STOP=1 \
    --username "$POSTGRES_USER" \
    --dbname "$POSTGRES_DB" \
    --set=auth_password="$AUTH_PASSWORD" \
    --set=document_password="$DOCUMENT_PASSWORD" \
    --set=link_password="$LINK_PASSWORD" <<'SQL'

CREATE USER auth_user WITH PASSWORD :'auth_password';
CREATE USER document_user WITH PASSWORD :'document_password';
CREATE USER link_user WITH PASSWORD :'link_password';

CREATE DATABASE dockloud_auth OWNER auth_user;
CREATE DATABASE dockloud_document OWNER document_user;
CREATE DATABASE dockloud_link OWNER link_user;

SQL