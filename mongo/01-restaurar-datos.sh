#!/bin/bash
# Carga la copia de la base de datos hecha con mongodump
set -e

mongorestore \
  --username "$MONGO_INITDB_ROOT_USERNAME" \
  --password "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase admin \
  --nsInclude 'punto-recarga.*' \
  --gzip --archive=/docker-entrypoint-initdb.d/punto-recarga.archive.gz
