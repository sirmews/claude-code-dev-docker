# Claude Code Docker Environment

Isolated Docker container with Claude Code for development work.

## Usage

### Quick Start
```bash
make build    # Build the claude-dev-base image
make run      # Run container with current directory mounted
```

### Alternative with docker-compose
```bash
docker-compose up -d --build
docker-compose exec claude-dev bash
```

### All Commands
```bash
make help     # Show all available commands
make build    # Build the claude-dev-base image
make test     # Test the built image
make run      # Run container with current dir mounted
make shell    # Enter running container
make clean    # Clean up containers and images
```

Your current directory is mounted at `/workspace` in the container, excluding any host Claude configuration files.

## What's included

- Claude Code CLI with custom settings (no co-author, ripgrep enforcement)
- Node.js 18
- Python 3
- Git
- Development tools: tree, jq, wget, ripgrep, fd-find, bat

## Using in Other Projects

After building the base image here:
1. Copy a simple `docker-compose.yml` to your project:
```yaml
version: '3.8'
services:
  claude-dev:
    image: claude-dev-base
    volumes:
      - .:/workspace
    working_dir: /workspace
    stdin_open: true
    tty: true
    command: bash
```

2. Run `docker-compose up -d && docker-compose exec claude-dev bash`

The container isolates Claude Code configuration from your host system while providing access to your project files.