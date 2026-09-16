# Stage 1: Dependencies
FROM node:20-alpine AS base

WORKDIR /app

# Copy package*.json first for layer caching
COPY package*.json ./

# Install production dependencies
RUN npm ci --only=production

# Stage 2: Production runtime
FROM node:20-alpine AS runner

# Add proper LABEL metadata
LABEL maintainer="Nadu_dev" \
      description="Self-hosted Terabox bulk download API with ZIP archiving and FTP transfer" \
      version="1.1.0" \
      org.opencontainers.image.title="TeraboxBulkDownloader" \
      org.opencontainers.image.description="Self-hosted Terabox bulk download API with ZIP archiving and FTP transfer" \
      org.opencontainers.image.authors="Nadu_dev" \
      org.opencontainers.image.version="1.1.0" \
      org.opencontainers.image.licenses="MIT"

# Set working directory to /app
WORKDIR /app

# Set NODE_ENV=production
ENV NODE_ENV=production

# Copy production node_modules from base stage
COPY --from=base /app/node_modules ./node_modules

# Copy source code
COPY . .

# Create downloads directory
RUN mkdir -p /app/downloads

# Expose port 3000
EXPOSE 3000

# Start the application
CMD ["node", "src/server.js"]
