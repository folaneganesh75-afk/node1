# ==================================
# Stage 1: Testing
# ==================================

FROM node:22-alpine AS testing

WORKDIR /app

COPY package*.json ./

RUN npm install

RUN echo "========== CHECKING VULNERABLE DEPENDENCIES =========="

RUN npm ls sigstore --all || true

RUN npm ls tar --all || true

RUN echo "========== DEPENDENCY CHECK COMPLETED =========="


COPY . .

RUN echo "========== RUNNING ESLINT =========="

RUN npm run lint

RUN echo "========== RUNNING UNIT TESTS =========="

RUN npm test


# ==================================
# Stage 2: Production
# ==================================

FROM node:22-alpine AS production

WORKDIR /app

COPY package*.json ./

RUN npm install --omit=dev

COPY --from=testing /app/index.js ./index.js

EXPOSE 3000


# ==================================
# Docker Health Check
# ==================================

HEALTHCHECK --interval=30s \
            --timeout=5s \
            --start-period=10s \
            --retries=3 \
            CMD node -e "require('http').get('http://127.0.0.1:3000/health', (r) => process.exit(r.statusCode === 200 ? 0 : 1)).on('error', () => process.exit(1))"


# ==================================
# Start Application
# ==================================

CMD ["npm", "start"]