
# ==================================
# Stage 1: Production
# ==================================

FROM node:22-alpine AS production

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies only
RUN npm install --omit=dev

# Copy application code
COPY index.js ./

# Expose Node.js application port
EXPOSE 3000

# Start application
CMD ["npm", "start"]
