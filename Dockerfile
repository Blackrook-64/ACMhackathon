# Stage 1: Build the React + Vite frontend with base path "/"
FROM node:24-slim AS builder

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY index.html postcss.config.js tailwind.config.js tsconfig.json vite.config.ts ./
COPY public ./public
COPY src ./src

# Force base path "/" (not GitHub Pages "/ACMhackathon/") and same-origin API calls
ENV GITHUB_ACTIONS=""
ENV VITE_API_BASE_URL=""
RUN npm run build

# Stage 2: Minimal runtime image serving both dist/ and /api/*
FROM node:24-slim

WORKDIR /app

ENV NODE_ENV=production
ENV HOST=0.0.0.0

COPY package.json ./
COPY server/db.mjs server/index.mjs server/seed-credentials.mjs ./server/
COPY src/data/seedData.ts ./src/data/seedData.ts
COPY src/types/index.ts ./src/types/index.ts
COPY --from=builder /app/dist ./dist

EXPOSE 4000

CMD ["node", "server/index.mjs"]
