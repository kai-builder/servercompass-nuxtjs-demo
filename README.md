# Nuxt.js Demo - Server Compass

> A production-ready Nuxt.js 3 application template for self-hosting with [Server Compass](https://servercompass.app/)

Self host Nuxt.js on any VPS in minutes. This demo shows how to deploy Nuxt.js to a VPS, install Nuxt.js with Docker, and manage environment variables in a self-hosted Nuxt.js setup.

## Quick Start

```bash
# Clone the repository
git clone https://github.com/kai-builder/servercompass-nuxtjs-demo.git
cd servercompass-nuxtjs-demo

# Copy environment variables
cp .env.example .env

# Install dependencies and run locally
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) to see the app.

## Environment Variables

| Variable | Description |
|---|---|
| `NUXT_PUBLIC_APP_NAME` | Application display name |
| `NUXT_PUBLIC_API_URL` | Public API endpoint |
| `NUXT_PUBLIC_ENVIRONMENT` | Deployment environment (`production`, `staging`, `development`) |
| `NUXT_PUBLIC_VERSION` | Application version |
| `DATABASE_URL` | PostgreSQL connection string (server-side only) |
| `API_SECRET_KEY` | Secret key for API authentication (server-side only) |

`NUXT_PUBLIC_*` variables are exposed to the browser. `DATABASE_URL` and `API_SECRET_KEY` stay on the server and are never sent to the client.

## API Endpoints

| Endpoint | Description |
|---|---|
| `GET /api/health` | Health check |
| `GET /api/env` | Returns public environment variables as JSON |

## Docker

```bash
# Build the image
docker build -t servercompass-nuxtjs-demo .

# Run with environment variables
docker run -p 3000:3000 \
  -e NUXT_PUBLIC_APP_NAME="My App" \
  -e NUXT_PUBLIC_API_URL="https://api.example.com" \
  -e NUXT_PUBLIC_ENVIRONMENT="production" \
  -e NUXT_PUBLIC_VERSION="1.0.0" \
  -e DATABASE_URL="postgresql://user:password@localhost:5432/mydb" \
  -e API_SECRET_KEY="your-secret-key" \
  servercompass-nuxtjs-demo
```

The Dockerfile uses a multi-stage build: dependencies and the Nuxt build run in the first stage, and only the Nitro `.output` directory is copied into the slim runtime image.

## Deploy to Your VPS

Deploy this Nuxt.js application to any VPS in minutes with [Server Compass](https://servercompass.app/) - the modern way to self host Nuxt.js applications.

1. Visit [servercompass.app](https://servercompass.app/)
2. Connect your repository
3. Set your environment variables
4. Deploy

## Project Structure

```
servercompass-nuxtjs-demo/
├── pages/
│   └── index.vue          # Main page displaying env vars
├── server/
│   └── api/
│       ├── env.get.ts     # GET /api/env
│       └── health.get.ts  # GET /api/health
├── app.vue                # Root app shell
├── nuxt.config.ts         # Nuxt configuration
├── Dockerfile             # Multi-stage Docker build
├── .env.example           # Environment variable template
└── package.json
```

## Keywords

self host nuxt, deploy nuxt to vps, install nuxt, nuxt docker deployment, self-hosted nuxt.js, nuxt 3 vps
