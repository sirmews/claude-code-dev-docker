.PHONY: build test run shell clean help

# Build the Claude dev base image
build:
	docker build -t claude-dev-base .

# Test the container
test: build
	docker run --rm claude-dev-base claude --version

# Run container with current directory mounted
run: build
	docker run -it --rm -v $(PWD):/workspace -w /workspace claude-dev-base bash

# Enter running container shell
shell:
	docker exec -it claude-dev bash

# Clean up containers and images
clean:
	docker-compose down
	docker rmi claude-dev-base 2>/dev/null || true

help:
	@echo "Claude Dev Docker Commands:"
	@echo "  make build     - Build the claude-dev-base image"
	@echo "  make test      - Test the built image"
	@echo "  make run       - Run container with current dir mounted"
	@echo "  make shell     - Enter running container"
	@echo "  make clean     - Clean up containers and images"