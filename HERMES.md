# Hermes Context: Lawe Project Guidelines

## How to Run the Project

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd lawe
   ```

2. **Environment setup**
   ```bash
   cp .env.example .env
   # Edit .env with your favorite editor fill in the required values:
     - DATABASE_URL (PostgreSQL connection string)
     - NATS_URL (NATS server address)
     - JWT_SECRET (for token signing)
     - Optional: GATEWAY_PORT, WEB_PORT, LOG_LEVEL
   ```

3. **Install dependencies**
   - Go: ensure Go 1.25+ is installed and `go.mod` dependencies are fetched (`go mod tidy`)
   - Node.js: for the web UI, `cd web && npm install`

4. **Start infrastructure services (PostgreSQL, NATS)**
   ```bash
   docker-compose up -d
   ```

5. **Run database migrations**
   ```bash
   go run ./cmd/migrate
   ```

6. **Start the gateway (backend)**
   ```bash
   go run ./cmd/gateway
   ```

7. **Start the web UI (frontend)**
   ```bash
   cd web
   npm start
   ```

   The UI will be available at `http://localhost:3000` (or port set in `.env`).

## Development Workflow

For faster development, consider the following tools and practices:

- **Go backend**: Use [air](https://github.com/cosmtrek/air) for live reload.
  ```bash
  # Install air (if not present)
  go install github.com/cosmtrek/air@latest
  # Run with hot reload
  air
  ```
  Or use the provided Makefile target: `make dev`.

- **Frontend**: Vite already provides fast hot module replacement. Run `npm run dev` (or `npm start` as defined) for instant updates.

- **Database**: Use Docker Compose to spin up PostgreSQL and NATS quickly:
  ```bash
  docker-compose up -d
  ```

- **Testing**: Run tests frequently with `go test ./...` and `npm test`. Consider using `gotestsum` for richer output.

- **Code formatting**: Enable `gofmt`/`goimports` on save in your editor. Use `golangci-lint` for linting.

- **Pre-commit hooks**: Consider setting up pre-commit to run fmt, vet, and tests.

- **API documentation**: Use Swagger/OpenAPI annotations (e.g., swaggo/swag) to generate docs automatically.

- **Profiling**: Use `go tool pprof` to profile CPU/memory usage.

## How to Build

### Backend (Go)
```bash
# Build all binaries
go build -o bin/agent ./cmd/agent
go build -o bin/gateway ./cmd/gateway
go build -o bin/cli ./cmd/cli
go build -o bin/migrate ./cmd/migrate
```

### Frontend (React)
```bash
cd web
npm run build   # produces static files in web/build
```

## Coding Style

- **Language**: Go 1.25+ for backend, JavaScript/React for frontend.
- **Formatting**: Use `go fmt` (or `gofmt`) before committing. In VS Code enable `editor.formatOnSave`.
- **Linting**: Recommended to run `golangci-lint` locally.
- **Imports**: Group standard library, third-party, project internal. Use `goimports` to sort.
- **Naming**:
  - Exported names: MixedCaps.
  - Unexported: camelCase.
  - Interfaces: noun or adjective + er (e.g., `Executor`, `Stoppable`).
  - Structs: nouns or noun phrases (`Agent`, `JobScheduler`).
  - Functions: verbs or verb phrases (`Start`, `ExecuteCommand`).
  - Packages: lowercase, single word, no underscores.
- **Comments**: Write godoc-style comments for exported items. Keep comments concise and up-to-date.
- **Error handling**: Check errors explicitly; use `%w` for wrapping when adding context.
- **Logging**: Use `slog` (standard library) with structured logging. Pass a logger via context when possible.
- **Context**: Pass `context.Context` as first parameter in functions that may block or need cancellation.
- **Dependency Injection**: Prefer injecting dependencies (e.g., repositories, clients) via struct constructors rather than globals.
- **Avoid globals**: Except for immutable configuration or singletons initialized at startup.

## Build Commands

| Component | Command | Output |
|-----------|---------|--------|
| Agent binary | `go build -o bin/agent ./cmd/agent` | `bin/agent` |
| Gateway binary | `go build -o bin/gateway ./cmd/gateway` | `bin/gateway` |
| CLI binary | `go build -o bin/cli ./cmd/cli` | `bin/cli` |
| Migration tool | `go build -o bin/migrate ./cmd/migrate` | `bin/migrate` |
| All Go binaries | `go build -o bin/ ./cmd/...` | builds all commands |
| Frontend (production) | `cd web && npm run build` | `web/build/` |
| Frontend (dev) | `cd web && npm start` | runs dev server |

## Test Commands

### Backend
```bash
# Run all tests
go test ./...

# Run tests with coverage
go test ./... -coverprofile=coverage.out
go tool cover -html=coverage.out

# Run a specific package
go test ./internal/database -v
```

### Frontend
```bash
cd web
npm test        # runs Jest tests
npm run test:watch # watch mode
```

## Conventions

- **Git commit messages**: Use imperative mood, short (<50 chars) summary line, optional body. Example: `feat(gateway): add JWT middleware`.
- **Branching**: `main` branch is stable. Feature branches: `feature/<short-description>`. Bugfix: `bugfix/<issue-id>`.
- **Pull requests**: Must pass CI (tests, lint). Request at least one review.
- **API versioning**: Prefix REST endpoints with `/api/v1/`. WebSocket version via query param or subprotocol.
- **Configuration**: Prefer environment variables; provide `.env.example`. Avoid hardcoding.
- **Database migrations**: Use the `migrate` command; each migration file timestamped and reversible.
- **Plugins**: Place source in `internal/plugin/examples/` or external repo; build outputs go to `./plugins/`. Plugins must implement the `Plugin` interface (`Init`, `Start`, `Stop`).
- **Documentation**: Keep `docs/` updated with any feature or API change. Use markdown.
- **Changelog**: Add entries to `CHANGELOG.md` (if present) for notable changes.
- **Licensing**: All new files must carry the MIT license header (same as existing files).

This file serves as context for the Hermes assistant when working on the Lawe project.