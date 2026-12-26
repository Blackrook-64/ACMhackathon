FROM node:24-slim

WORKDIR /app

ENV NODE_ENV=production
ENV HOST=0.0.0.0

COPY package.json ./
COPY server/db.mjs server/index.mjs server/seed-credentials.mjs ./server/
COPY src/data/seedData.ts ./src/data/seedData.ts
COPY src/types/index.ts ./src/types/index.ts

EXPOSE 4000

CMD ["node", "server/index.mjs"]
