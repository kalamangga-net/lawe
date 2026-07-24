# Development Guide

## Prerequisites
- Go 1.22+
- Node.js 18+
- PostgreSQL 15+
- Docker & Docker Compose
- NATS Server

## Setup
1. Clone the repository
2. Copy `.env.example` to `.env` and fill in required values
3. Run database migrations:
   ```bash
   go run ./cmd/migrate
   ```
4. Start infrastructure services:
   ```bash
   docker-compose up -d
   ```
5. Build and run the gateway:
   ```bash
   go run ./cmd/gateway
   ```
6. In another terminal, start the web UI:
   ```bash
   cd web
   npm install
   npm start
   ```

## Running Tests
```bash
go test ./...
cd web && npm test
```

## Contributing
Please read CONTRIBUTING.md for details on our code of conduct and the process for submitting pull requests.