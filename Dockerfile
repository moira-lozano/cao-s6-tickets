FROM node:24.20.0-bookworm-slim

WORKDIR /app

ENV NODE_ENV=production

COPY package.json package-lock.json ./

RUN npm ci --omit=dev

COPY . .

RUN chown -R node:node /app

USER node

CMD ["node", "scripts/service.ts", "start"]
