# syntax=docker/dockerfile:1

# ── Stage 1: install & build ─────────────────────────────────────────────────
FROM node:22-alpine AS builder

WORKDIR /app

# Copy dependency manifests first for layer caching.
# This layer is only invalidated when package.json or the lockfile changes.
COPY package.json package-lock.json* ./
RUN npm ci

# Copy source after dependencies to maximise cache reuse.
COPY . .

# Build-time public env vars are inlined by Nuxt at build time.
ARG NUXT_PUBLIC_APP_NAME="ServerCompass Nuxt.js Demo"
ARG NUXT_PUBLIC_API_URL="https://api.servercompass.app"
ARG NUXT_PUBLIC_ENVIRONMENT="production"
ARG NUXT_PUBLIC_VERSION="1.0.0"

ENV NUXT_PUBLIC_APP_NAME=$NUXT_PUBLIC_APP_NAME \
    NUXT_PUBLIC_API_URL=$NUXT_PUBLIC_API_URL \
    NUXT_PUBLIC_ENVIRONMENT=$NUXT_PUBLIC_ENVIRONMENT \
    NUXT_PUBLIC_VERSION=$NUXT_PUBLIC_VERSION \
    NUXT_TELEMETRY_DISABLED=1

RUN npm run build

# ── Stage 2: minimal runtime ──────────────────────────────────────────────────
FROM node:22-alpine

WORKDIR /app

# Only the Nitro output is needed at runtime.
COPY --from=builder /app/.output ./.output
COPY .env.example .env.example

ENV NUXT_HOST=0.0.0.0 \
    NUXT_PORT=3000 \
    NUXT_TELEMETRY_DISABLED=1

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD wget -qO- http://localhost:3000/api/health || exit 1

CMD ["node", ".output/server/index.mjs"]
