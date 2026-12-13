FROM --platform=$BUILDPLATFORM node:24 AS build

WORKDIR /opt/node_app

ENV COREPACK_ENABLE_DOWNLOAD_PROMPT=0
ENV NODE_OPTIONS=--max-old-space-size=4096
RUN (command -v corepack >/dev/null 2>&1 || npm install -g corepack) && corepack enable

COPY . .

RUN --mount=type=cache,id=pnpm-store,target=/pnpm/store \
    pnpm install --frozen-lockfile \
    --store-dir /pnpm/store --package-import-method copy \
    --config.fetch-timeout=600000

ARG NODE_ENV=production
RUN pnpm build:app:docker

FROM nginx:stable-alpine-slim
ARG APK_REFRESH_STAMP=""
RUN : "${APK_REFRESH_STAMP}" && apk upgrade --no-cache
COPY --from=build /opt/node_app/excalidraw-app/build /usr/share/nginx/html
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
