.PHONY: all build run test tidy fmt vet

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

# Clean binaries
clean:
	rm -rf bin/
