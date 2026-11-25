# syntax=docker/dockerfile:1
FROM node:20.12.0-bookworm-slim AS build
ENV CYPRESS_INSTALL_BINARY=0 \
    NODE_OPTIONS=--max-old-space-size=4096
RUN npm install --global pnpm@10.9.0

WORKDIR /app/AppFlowy-Web-Editor
COPY AppFlowy-Web-Editor/ ./
RUN pnpm install --frozen-lockfile && pnpm run build

WORKDIR /app/AppFlowy-Chat
COPY AppFlowy-Chat/ ./
RUN npx --yes pnpm@8.5.0 install --frozen-lockfile \
    && npx --yes pnpm@8.5.0 run build

WORKDIR /app/AppFlowy-Web
COPY AppFlowy-Web/ ./
RUN pnpm install --frozen-lockfile
ARG AF_BASE_URL
ARG AF_GOTRUE_URL
ARG AF_WS_URL
RUN pnpm run build

FROM nginx:1.28-alpine
COPY --from=build /app/AppFlowy-Web/dist/ /usr/share/nginx/html/
COPY AppFlowy-Web/docker/nginx.conf /etc/nginx/nginx.conf
