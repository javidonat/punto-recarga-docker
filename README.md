# Punto de recarga con Docker

Aplicación web para organizar los turnos de los puntos de recarga: API REST con Express y MongoDB, que además sirve el frontend (HTML, CSS y JavaScript).

Imágenes publicadas en GitHub Container Registry:

- `ghcr.io/javidonat/punto-recarga-app:1.0`: la aplicación (backend + frontend)
- `ghcr.io/javidonat/punto-recarga-mongo:1.0`: MongoDB 7.0 con los datos iniciales

## Requisitos

Solo Docker (con Docker Compose). No hace falta instalar Node.js ni MongoDB.

## Puesta en marcha

```bash
git clone https://github.com/javidonat/punto-recarga-docker.git
cd punto-recarga-docker
cp .env.example .env        # y edita .env para poner tus propias claves
docker compose pull         # descarga las imágenes desde ghcr.io
docker compose up -d        # arranca MongoDB y la aplicación
```

Abre http://localhost:3000

## Parar

```bash
docker compose down         # para y borra los contenedores (los datos se conservan)
docker compose down -v      # además BORRA los datos (vuelven los iniciales)
```
