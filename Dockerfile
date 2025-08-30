FROM node:18-slim

# Install essential tools and development utilities
RUN apt-get update && apt-get install -y \
    curl \
    git \
    python3 \
    python3-pip \
    ca-certificates \
    tree \
    jq \
    wget \
    ripgrep \
    fd-find \
    bat \
    && rm -rf /var/lib/apt/lists/*

# Install Claude Code
RUN curl -fsSL https://claude.ai/install.sh | bash

# Add Claude to PATH
ENV PATH="/root/.local/bin:$PATH"

# Create Claude config directory and set up defaults
RUN mkdir -p /root/.config/claude
COPY settings.json /root/.config/claude/settings.json

# Set up working directory
WORKDIR /workspace

# Copy current directory (excluding Claude files via .dockerignore)
COPY . .

# Default command
CMD ["bash"]