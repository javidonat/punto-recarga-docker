# Punto de recarga con Docker

Aplicación web para gestionar los turnos de los puntos de recarga. El backend es una API REST hecha con Express y MongoDB, y es el mismo servidor el que sirve el frontend.

Las imágenes están publicadas en GitHub Container Registry:

- ghcr.io/javidonat/punto-recarga-app:1.0: la aplicación, backend y frontend juntos.
- ghcr.io/javidonat/punto-recarga-mongo:1.0: MongoDB 7.0 con los datos iniciales ya cargados.

## Requisitos

Solo hace falta tener Docker con Docker Compose. No hay que instalar Node.js ni MongoDB.

## Cómo arrancarlo

1. git clone https://github.com/javidonat/punto-recarga-docker.git
2. cd punto-recarga-docker
3. cp .env.example .env
4. Edita el archivo .env y pon tus propias claves.
5. docker compose pull
6. docker compose up -d

Cuando esté en marcha, la aplicación se abre en http://localhost:3000

Para entrar como administrador sin registrarse: admin@recarga.com con la contraseña 1234.

## Cómo pararlo

Para pararlo se usa docker compose down. Los datos se guardan en un volumen, así que no se pierden al parar. Si quieres borrarlos y volver a los datos iniciales, usa docker compose down -v.
