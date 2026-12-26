FROM python:3.12-slim AS builder

WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential python3-dev openssl libsndfile1 git curl xz-utils \
    && rm -rf /var/lib/apt/lists/* \
    && curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable \
    && . $HOME/.cargo/env \
    && rustc --version && cargo --version \
    && curl -fsSL https://nodejs.org/dist/v24.14.1/node-v24.14.1-linux-x64.tar.xz -o /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz \
    && node --version && npm --version

COPY --from=ghcr.io/astral-sh/uv:0.11.7 /uv /usr/local/bin/uv
COPY --from=ghcr.io/astral-sh/uv:0.11.7 /uvx /usr/local/bin/uvx

# Copy source
COPY . /app

ENV UV_PROJECT_ENVIRONMENT=/app/.venv \
    UV_LINK_MODE=copy \
    PRISMA_BINARY_CACHE_DIR=/app/prisma-binaries \
    PYTHONPATH="/app/.github/packaging:${PYTHONPATH}" \
    PATH="/root/.cargo/bin:/app/.venv/bin:${PATH}"

RUN uv sync --frozen --no-install-project --no-install-workspace --no-default-groups --no-editable \
    --extra proxy --extra proxy-runtime --extra extra_proxy --extra semantic-router \
    --python python3 2>&1 | tail -5 || pip install -e ".[proxy]"

# Build the admin UI from source
RUN cd /app/litellm/ui/litellm-dashboard && npm install --legacy-peer-deps && npm run build && rm -rf /app/litellm/proxy/_experimental/out && mkdir -p /app/litellm/proxy/_experimental/out && cp -r /app/litellm/ui/litellm-dashboard/out/* /app/litellm/proxy/_experimental/out/ && echo "UI build complete"

# Rust extension is pre-built on host and included in source tree.
# Set PYTHONPATH so the litellm package is importable without installation.
ENV PYTHONPATH="/app:${PYTHONPATH}"
# Create a wrapper for the litellm CLI (entrypoint expects 'litellm' command).
RUN printf '#!/bin/sh\nexec python -c "from litellm import run_server; run_server()" "$@"\n' > /usr/local/bin/litellm && chmod +x /usr/local/bin/litellm

RUN PRISMA_BINARY_CACHE_DIR=/app/prisma-binaries prisma generate --schema=/app/litellm/proxy/schema.prisma 2>&1 | tail -5 || true
RUN PRISMA_BINARY_CACHE_DIR=/app/prisma-binaries prisma py fetch 2>&1 | tail -5 || true

FROM python:3.12-slim AS runtime
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash openssl tzdata python3 libsndfile1 curl xz-utils \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL https://nodejs.org/dist/v24.14.1/node-v24.14.1-linux-x64.tar.xz -o /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz

# Copy prisma binaries from the pre-built image for the query engine.
COPY --from=docker.litellm.ai/berriai/litellm:main-stable /opt/prisma /opt/prisma

COPY --from=builder /app /app
ENV PYTHONPATH="/app:/app/litellm/proxy-extras:${PYTHONPATH}" \
    PRISMA_BINARY_CACHE_DIR=/app/prisma-binaries \
    PRISMA_CLI_PATH=/app/prisma-binaries/node_modules/.bin/prisma \
    PRISMA_CLI_QUERY_ENGINE_TYPE=binary \
    PRISMA_OFFLINE_MODE=true \
    PATH="/app/.venv/bin:${PATH}"
EXPOSE 4000
RUN printf '#!/bin/sh\nexec python -c "from litellm import run_server; run_server()" "$@"\n' > /usr/local/bin/litellm && chmod +x /usr/local/bin/litellm
RUN chmod +x /app/litellm/deploy/docker/docker-entrypoint.sh
ENTRYPOINT ["/app/litellm/deploy/docker/docker-entrypoint.sh"]
CMD ["--config", "/app/config.yaml", "--port", "4000"]
