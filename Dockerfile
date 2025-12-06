# ----------------------------------------------------------------------------
# Etapa 1: Base
# ----------------------------------------------------------------------------
ARG NODE_VERSION=20-alpine
FROM node:${NODE_VERSION} AS base

WORKDIR /app

ENV NODE_ENV=production \
    TZ=UTC

# ----------------------------------------------------------------------------
# Etapa 2: Dependencias (Target para Desarrollo)
# ----------------------------------------------------------------------------
FROM base AS deps

# Esta etapa instala TODO (incluyendo devDependencies como 'tsx')
# Es perfecta para usarla en docker-compose de desarrollo
COPY package.json package-lock.json ./
RUN npm ci --include=dev

# ----------------------------------------------------------------------------
# Etapa 3: Build
# ----------------------------------------------------------------------------
FROM base AS build

COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npm run build

# ----------------------------------------------------------------------------
# Etapa 4: Producción Final
# ----------------------------------------------------------------------------
FROM base AS prod

ARG PORT=3000
ENV PORT=${PORT}

COPY package.json package-lock.json ./
RUN npm pkg delete scripts.prepare && npm ci --omit=dev && npm cache clean --force

# Copiamos el build y asignamos permisos al usuario 'node'
COPY --chown=node:node --from=build /app/dist ./dist

USER node

EXPOSE ${PORT}

CMD ["node", "dist/server.js"]