ARG TAG=14-alpine
FROM node:${TAG}

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY src ./src

USER node

EXPOSE 3000
CMD ["node", "src/server.js"]
