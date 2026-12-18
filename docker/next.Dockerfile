# Shared build for both Next.js apps. Build context = app directory.
FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends openssl ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
# NEXT_PUBLIC_* values are inlined at build time (browser-facing gateway URL).
ARG NEXT_PUBLIC_API_URL=http://localhost:18080
ENV NEXT_PUBLIC_API_URL=$NEXT_PUBLIC_API_URL NEXT_TELEMETRY_DISABLED=1
RUN npx prisma generate && npm run build
ARG PORT=3000
ENV PORT=$PORT
EXPOSE $PORT
CMD ["sh", "-c", "npx next start -p $PORT"]
