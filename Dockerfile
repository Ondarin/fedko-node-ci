FROM node:lts

WORKDIR /app

# Dependencies are copied first so that this layer stays cached
COPY package*.json ./
RUN npm install --omit=dev

COPY . .

EXPOSE 3000

CMD ["node", "index.js"]
