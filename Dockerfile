# Stage 1: Testing
FROM node:22-alpine AS testing

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

RUN echo "========== RUNNING ESLINT =========="
RUN npm run lint

RUN echo "========== RUNNING UNIT TESTS =========="
RUN npm test

# Stage 2: Production
FROM node:22-alpine AS production

WORKDIR /app

COPY package*.json ./

RUN npm install --omit=dev

COPY --from=testing /app/index.js ./index.js

EXPOSE 3000

CMD ["npm", "start"]