FROM mongo:7.0
LABEL org.opencontainers.image.source=https://github.com/javidonat/punto-recarga-docker

# Lo que hay en esta carpeta se ejecuta solo la primera vez, con el volumen vacío
COPY punto-recarga.archive.gz 01-restaurar-datos.sh /docker-entrypoint-initdb.d/
