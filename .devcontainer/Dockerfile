FROM mcr.microsoft.com/devcontainers/base:ubuntu

RUN apt-get update && apt-get install -y \
    git curl docker.io docker-compose vim iproute2 net-tools \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# create vscode user with uid 1000 for compatibility
RUN useradd -m -u 1000 vscode || true

USER vscode
WORKDIR /home/vscode
