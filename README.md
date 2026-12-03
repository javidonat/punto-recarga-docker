# Punto de recarga con Docker

Aplicación web para gestionar los turnos de los puntos de recarga. El backend es una API REST hecha con Express y MongoDB, y es el mismo servidor el que sirve el frontend.

Las imágenes están publicadas en GitHub Container Registry:

- `ghcr.io/javidonat/punto-recarga-app:1.0`: la aplicación, backend y frontend juntos.
- `ghcr.io/javidonat/punto-recarga-mongo:1.0`: MongoDB 7.0 con los datos iniciales ya cargados.

## Requisitos

Solo hace falta tener Docker con Docker Compose. No hay que instalar Node.js ni MongoDB.

## Cómo arrancarlo

```bash
git clone https://github.com/javidonat/punto-recarga-docker.git
cd punto-recarga-docker
cp .env.example .env
docker compose pull
docker compose up -d
```

Antes de arrancar, edita el archivo `.env` y pon tus propias claves.

Cuando esté en marcha, la aplicación se abre en http://localhost:3000

## Cómo pararlo

```bash
docker compose down
```

Los datos se guardan en un volumen, así que no se pierden al parar. Si quieres borrarlos y volver a los datos iniciales, usa `docker compose down -v`.
