FROM node:20-slim

WORKDIR /app

# Instala dependências para compilar better-sqlite3
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends \
    python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

EXPOSE 18888

CMD ["node", "server.js"]
