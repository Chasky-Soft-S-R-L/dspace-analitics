FROM node:20-alpine
WORKDIR /app

# Dependencias primero (mejor cache de capas)
COPY package*.json ./
RUN npm ci --omit=dev || npm install --omit=dev

# Resto del código
COPY . .

ENV NODE_ENV=production
EXPOSE 4000
CMD ["node", "server.js"]