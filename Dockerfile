FROM python:3.12-slim AS builder

WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential python3-dev openssl libsndfile1 nodejs npm git curl \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.11.7 /uv /usr/local/bin/uv
COPY --from=ghcr.io/astral-sh/uv:0.11.7 /uvx /usr/local/bin/uvx

# Copy source
COPY . /app

ENV UV_PROJECT_ENVIRONMENT=/app/.venv \
    UV_LINK_MODE=copy \
    PATH="/app/.venv/bin:${PATH}"

RUN uv sync --frozen --no-install-project --no-install-workspace --no-default-groups --no-editable \
    --extra proxy --extra proxy-runtime --extra extra_proxy --extra semantic-router \
    --python python3 2>&1 | tail -5 || pip install -e ".[proxy]"

RUN if [ -f litellm/deploy/docker/build_admin_ui.sh ]; then sed -i 's/\r$//' litellm/deploy/docker/build_admin_ui.sh && chmod +x litellm/deploy/docker/build_admin_ui.sh && ./litellm/deploy/docker/build_admin_ui.sh; fi

RUN uv sync --frozen --no-default-groups --no-editable \
    --extra proxy --extra proxy-runtime --extra extra_proxy --extra semantic-router \
    --python python3 2>&1 | tail -5 || true

RUN prisma generate --schema=/app/litellm/proxy/schema.prisma 2>&1 | tail -5 || true

FROM python:3.12-slim AS runtime
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash openssl tzdata nodejs npm python3 libsndfile1 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app /app
ENV PATH="/app/.venv/bin:${PATH}"
EXPOSE 4000
RUN chmod +x /app/litellm/deploy/docker/docker-entrypoint.sh
ENTRYPOINT ["/app/litellm/deploy/docker/docker-entrypoint.sh"]
CMD ["--port", "4000"]
