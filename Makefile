.PHONY: all build run test tidy fmt vet lint

# Go parameters
GOCMD=go
GOBUILD=$(GOCMD) build
GOCLEAN=$(GOCMD) clean
GOTEST=$(GOCMD) test
GOGET=$(GOCMD) get
GOMOD=$(GOCMD) mod
GOFMT=$(GOCMD) fmt
GOLINT=$(GOCMD) vet
GOVET=$(GOCMD) vet

# Binary names
BINARY_NAME=lawe-server
BINARY_UNIX=$(BINARY_NAME)_unix

# Directories
SRCDIR=./cmd/lawe-server
BUILD_DIR=./bin

all: build

build:
	$(GOBUILD) -o $(BUILD_DIR)/$(BINARY_NAME) -v $(SRCDIR)

run: build
	$(BUILD_DIR)/$(BINARY_NAME)

test:
	$(GOTEST) -v ./...

tidy:
	$(GOMOD) tidy

fmt:
	$(GOFMT) ./...

vet:
	$(GOVET) ./...

lint: vet
	# You can add more linters here if needed, e.g., golangci-lint

clean:
	$(GOCLEAN)
	rm -rf $(BUILD_DIR)
	rm -f coverage.out

.PHONY: all build run test tidy fmt vet lint clean
