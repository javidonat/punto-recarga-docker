#!/bin/bash
# Se ejecuta SOLO la primera vez que arranca el contenedor (volumen vacío).
# Restaura la copia de la base de datos "punto-recarga" (todas sus colecciones).
set -e

mongorestore \
  --username "$MONGO_INITDB_ROOT_USERNAME" \
  --password "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase admin \
  --nsInclude 'punto-recarga.*' \
  --gzip --archive=/docker-entrypoint-initdb.d/punto-recarga.archive.gz
