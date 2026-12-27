# Build context is this repository. The portal derives its fonts, logo and
# colour tokens from the site (scripts/sync-brand.mjs), so CI checks personal-site
# out into ./site before the build. Dockerfile.dockerignore allow-lists only
# what is needed.

FROM node:24-alpine@sha256:e67514e5d0f6c46656005e1b693b2ec9d52e80b641307de684d4a015ba7a4eaf AS builder

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
COPY site /site
ENV SITE_ROOT=/site
RUN npm run build

FROM node:24-alpine@sha256:e67514e5d0f6c46656005e1b693b2ec9d52e80b641307de684d4a015ba7a4eaf AS runtime

WORKDIR /app
ENV NODE_ENV=production
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --from=builder /app/build ./build

# Scaleway Serverless Containers routes to $PORT; adapter-node binds HOST:PORT.
# BODY_SIZE_LIMIT must be raised from its 512 KB default or image uploads 413.
ENV PORT=8080 \
    HOST=0.0.0.0 \
    BODY_SIZE_LIMIT=12M

USER node
EXPOSE 8080
CMD ["node", "build"]
