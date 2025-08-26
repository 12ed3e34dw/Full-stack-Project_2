# backend/Dockerfile

# База
FROM node:20-alpine AS base
WORKDIR /app

# Установим зависимости для возможной сборки нативных модулей (иногда нужно)
RUN apk add --no-cache python3 make g++

# Слой зависимостей
FROM base AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci

# Сборка
FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# На случай TypeORM/Prisma — убедись, что есть script "build"
RUN npm run build

# Прод-раннер
FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/package*.json ./
RUN npm ci --omit=dev
COPY --from=builder /app/dist ./dist

# Настроим порт
ENV PORT=3001
EXPOSE 3001

# Запуск
CMD ["node", "dist/main.js"]
