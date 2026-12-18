FROM debian:bookworm-slim

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Systempakete und Abhaengigkeiten fuer native Builds
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    curl \
    openssh-client \
    build-essential \
    pkg-config \
    libssl-dev \
    python3 \
    python3-dev \
    python3-pip \
    python3-venv \
    python-is-python3

# Node.js 24 und npm aus dem NodeSource-APT-Repository
RUN curl -fsSL https://deb.nodesource.com/setup_24.x \
    -o /tmp/nodesource_setup.sh \
    && bash /tmp/nodesource_setup.sh \
    && apt-get install -y --no-install-recommends nodejs \
    && test "$(node -p 'process.versions.node.split(".")[0]')" = 24 \
    && rm -f /tmp/nodesource_setup.sh


ENV CARGO_HOME=/root/.cargo \
    RUSTUP_HOME=/root/.rustup

ENV PATH="/root/.cargo/bin:${PATH}"

# Rust inklusive Cargo, rustfmt und Clippy
RUN curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs | \
    sh -s -- -y --no-modify-path --default-toolchain stable --profile default

# OpenCode CLI
RUN npm install -g @opencode/cli \
    && npm cache clean --force

WORKDIR /workspace

# Installationen bereits beim Image-Build pruefen
RUN git --version \
    && node --version \
    && npm --version \
    && rustc --version \
    && cargo --version \
    && python --version \
    && python -m pip --version \
    && opencode --version

ENTRYPOINT ["opencode"]
CMD []
