ARG BASE_IMAGE=python:3.14-slim-bookworm
FROM ${BASE_IMAGE}

ARG VIBE_VERSION=3.2.3
ARG TARGETARCH

ENV DEBIAN_FRONTEND=noninteractive \
    PATH="/home/vibe/.local/bin:${PATH}"

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    openssh-client \
    gnupg \
    jq \
    ripgrep \
    fd-find \
    bat \
    git-delta \
    pandoc \
    less \
    file \
    tree \
    unzip \
    xz-utils \
    vim \
    nano \
    tmux \
    && rm -rf /var/lib/apt/lists/*

RUN curl -LsSf -o /usr/local/bin/yq \
    "https://github.com/mikefarah/yq/releases/latest/download/yq_linux_${TARGETARCH}" \
    && chmod +x /usr/local/bin/yq

RUN useradd --create-home --shell /bin/bash vibe
USER vibe
WORKDIR /home/vibe

RUN curl -LsSf https://mistral.ai/vibe/install.sh | bash \
    && uv tool install --force "mistral-vibe==${VIBE_VERSION}" \
    && uv tool install csvkit

RUN mkdir -p /home/vibe/.vibe \
    && printf 'enable_telemetry = false\n' > /home/vibe/.vibe/config.toml \
    && mkdir -p /workspace

COPY --chmod=755 entrypoint.sh /usr/local/bin/vibe-entrypoint

WORKDIR /workspace
ENTRYPOINT ["vibe-entrypoint"]
