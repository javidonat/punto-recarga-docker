FROM node:26-alpine
LABEL org.opencontainers.image.source=https://github.com/javidonat/punto-recarga-docker

WORKDIR /app/backend

# Primero las dependencias para aprovechar la caché de capas
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev

COPY backend/ ./
COPY frontend/ ../frontend/

# Usuario sin privilegios por seguridad
USER node

EXPOSE 3000

CMD ["node", "src/server.js"]
