.PHONY: all build run test tidy fmt vet dev-backend dev-frontend dev install-tools

# Build all binaries
all: build

build:
	go build -o bin/lawe-server ./cmd/lawe-server
	go build -o bin/lawe-agent ./cmd/lawe-agent
	go build -o bin/lawectl ./cmd/lawectl

# Run the server (for development)
run-server:
	go run ./cmd/lawe-server

# Run the agent (for development)
run-agent:
	go run ./cmd/lawe-agent

# Run the CLI (for development)
run-ctl:
	go run ./cmd/lawectl

# Run tests
test:
	go test ./...

# Tidy dependencies
tidy:
	go mod tidy

# Format code
fmt:
	go fmt ./...

# Vet code
vet:
	go vet ./...

# Development: backend with air (live reload)
dev-backend:
	air

# Development: frontend (Vite dev server)
dev-frontend:
	cd web && npm start

# Development: run backend with air (for full dev, run dev-frontend in another terminal)
dev: dev-backend
	@echo "To run frontend alongside, execute 'make dev-frontend' in another terminal."

# Install development tools
install-tools:
	go install github.com/cosmtrek/air@latest
	go install github.com/rakyll/gotestsum@latest
	go install golang.org/x/lint/golint@latest
	go install honnef.co/go/tools/cmd/staticcheck@latest
	npm install -g npm-check-updates

# Clean binaries
clean:
	rm -rf bin/
