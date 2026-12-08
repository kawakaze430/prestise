# syntax=docker/dockerfile:1
FROM rust:1.86.0-bookworm AS builder
RUN apt-get update && apt-get install -y --no-install-recommends \
      clang libclang-dev lld pkg-config libssl-dev protobuf-compiler \
    && rm -rf /var/lib/apt/lists/*
ENV SQLX_OFFLINE=true \
    CARGO_BUILD_JOBS=2 \
    CARGO_NET_GIT_FETCH_WITH_CLI=true
WORKDIR /app
COPY AppFlowy-Cloud/ .
COPY AppFlowy-Collab-cloud/ /AppFlowy-Collab-cloud/

FROM builder AS cloud-build
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/usr/local/cargo/git \
    --mount=type=cache,target=/app/target,sharing=locked \
    cargo build --locked --profile ci --bin appflowy_cloud \
    && install -D target/ci/appflowy_cloud /out/appflowy_cloud

FROM builder AS worker-build
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/usr/local/cargo/git \
    --mount=type=cache,target=/app/target,sharing=locked \
    cargo build --locked --profile ci --bin appflowy_worker \
    && install -D target/ci/appflowy_worker /out/appflowy_worker

FROM builder AS admin-build
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/usr/local/cargo/git \
    --mount=type=cache,target=/app/target,sharing=locked \
    cargo build --locked --profile ci --bin admin_frontend \
    && install -D target/ci/admin_frontend /out/admin_frontend

FROM debian:bookworm-slim AS runtime
RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl libssl3 \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app

FROM runtime AS cloud
COPY --from=cloud-build /out/appflowy_cloud /usr/local/bin/
CMD ["appflowy_cloud"]

FROM runtime AS worker
COPY --from=worker-build /out/appflowy_worker /usr/local/bin/
CMD ["appflowy_worker"]

FROM runtime AS admin
COPY --from=admin-build /out/admin_frontend /usr/local/bin/
COPY --from=builder /app/admin_frontend/assets /app/assets
CMD ["admin_frontend"]
