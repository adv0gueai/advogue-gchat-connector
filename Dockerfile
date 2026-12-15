# AdVogue read-only Google Chat connector: upstream v2.10.2 + our search patch
FROM python:3.13-slim
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir uv
WORKDIR /app
RUN git clone --depth 1 --branch v2.10.2 https://github.com/taylorwilsdon/google_workspace_mcp.git .
COPY advogue-search.patch /tmp/advogue-search.patch
RUN git apply /tmp/advogue-search.patch && rm /tmp/advogue-search.patch
RUN uv sync --frozen --no-dev --extra disk
ENV MCP_ENABLE_OAUTH21=true \
    WORKSPACE_MCP_HOST=0.0.0.0 \
    WORKSPACE_MCP_OAUTH_PROXY_STORAGE_BACKEND=disk \
    WORKSPACE_MCP_OAUTH_PROXY_DISK_DIRECTORY=/data/oauth \
    WORKSPACE_MCP_CREDENTIALS_DIR=/data/creds \
    MALLOC_MMAP_THRESHOLD_=131072
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s CMD sh -c 'curl -fs http://localhost:${PORT:-8000}/health || exit 1'
CMD ["sh", "-c", "mkdir -p /data/oauth /data/creds && export WORKSPACE_MCP_PORT=${PORT:-8000} && exec /app/.venv/bin/python main.py --transport streamable-http --tools chat --read-only --disabled-tools send_message create_reaction"]
