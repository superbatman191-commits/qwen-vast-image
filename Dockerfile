# llama.cpp CUDA server with the tools the qwen-vast launch script needs preinstalled,
# so a fresh Vast.ai host skips apt-get and the cloudflared download at start.
FROM ghcr.io/ggml-org/llama.cpp:server-cuda
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates openssh-client \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL -o /cf https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 \
    && chmod +x /cf
