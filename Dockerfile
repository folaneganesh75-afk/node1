# Stage 1: Testing
FROM node:22-alpine AS testing

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

# Run ESLint
RUN npm run lint

# Run Unit Tests
RUN npm test


# Stage 2: Production
FROM node:22-alpine AS production

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY index.js .

EXPOSE 3000

CMD ["npm", "start"]