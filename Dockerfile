FROM node:22-alpine

WORKDIR /app

# Copy dependency definitions first for better Docker layer caching
COPY --chown=node:node backend/package*.json ./backend/

# Install production dependencies only
RUN npm ci --omit=dev --prefix ./backend

# Copy application source
COPY --chown=node:node backend/ ./backend/
COPY --chown=node:node frontend/ ./frontend/

# Application configuration
ENV PORT=3000
ENV HOST=0.0.0.0
ENV DATA_FILE=/data/tasks.json

EXPOSE 3000

USER node

CMD ["node", "backend/src/server.js"]
