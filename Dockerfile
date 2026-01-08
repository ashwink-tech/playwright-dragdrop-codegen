# Stage 1: Build
FROM node:20-bookworm AS builder

WORKDIR /playwright

# Copy source
COPY . .

# Install dependencies and build
RUN npm ci && npm run build

# Stage 2: Runtime
FROM node:20-bookworm

# Install Chromium dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libnss3 \
    libnspr4 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libdbus-1-3 \
    libxkbcommon0 \
    libatspi2.0-0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libasound2 \
    libpango-1.0-0 \
    libcairo2 \
    fonts-liberation \
    libgtk-3-0 \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /playwright

# Copy built artifacts from builder
COPY --from=builder /playwright/packages /playwright/packages
COPY --from=builder /playwright/node_modules /playwright/node_modules
COPY --from=builder /playwright/package.json /playwright/package.json

# Install Chromium browser (with dependencies)
RUN npx playwright install --with-deps chromium

# Clean up
RUN rm -rf /tmp/* /var/tmp/*

# Default command
ENTRYPOINT ["npx", "playwright", "codegen"]
