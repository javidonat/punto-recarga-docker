# MongoDB 7.0
FROM mongo:7.0
LABEL org.opencontainers.image.source=https://github.com/javidonat/punto-recarga-docker

# La copia de los datos y el script que la carga, en la carpeta que MongoDB ejecuta al inicializarse
COPY punto-recarga.archive.gz 01-restaurar-datos.sh /docker-entrypoint-initdb.d/
