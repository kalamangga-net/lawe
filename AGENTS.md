# Lawe AI Development Guide

## Coding Rules

- Go 1.25+
- Standard Library first
- No unnecessary dependencies
- Chi router
- slog for logging
- Context everywhere
- Interface first
- Dependency Injection

## Project Goals

- Provide a lightweight, secure, and efficient infrastructure control plane
- Enable real-time command execution and terminal streaming across managed nodes
- Offer a centralized dashboard for monitoring and managing diverse environments
- Support extensibility through a robust plugin system
- Ensure high performance and low resource consumption
- Maintain simplicity in installation, configuration, and usage
- Foster a community-driven, open-source ecosystem

## Naming

- Use clear, descriptive names for variables, functions, and types
- Follow Go naming conventions: MixedCaps for exported names, camelCase for unexported
- Prefix interface names with a noun or adjective describing the behavior (e.g., `Executor`, `Stoppable`)
- Name structs with nouns or noun phrases (e.g., `Agent`, `JobScheduler`)
- Use verbs for function names (e.g., `Start`, `Stop`, `ExecuteCommand`)
- Avoid abbreviations unless they are universally understood (e.g., `ID`, `URL`)
- Package names should be lowercase, single words, and not include the project name

## Folder Structure

```
lawe/
├── cmd/                  # Application entry points
│   ├── agent/            # Agent CLI and service
│   ├── gateway/          # Gateway API and WebSocket server
│   ├── cli/              # Command-line interface for management
│   └── migrate/          # Database migration tool
├── internal/             # Private application and library code
│   ├── agent/            # Agent-specific logic
│   ├── api/              # Internal API handlers and middleware
│   ├── auth/             # Authentication and authorization
│   ├── config/           # Configuration loading and validation
│   ├── database/         # Database access and models
│   ├── job/              # Job scheduling and execution
│   ├── logger/           # Logging setup using slog
│   ├── middleware/       # HTTP middleware (Chi-based)
│   ├── nats/             # NATS messaging wrapper
│   ├── plugin/           # Plugin system implementation
│   └── websocket/        # WebSocket connection handling
├── pkg/                  # Public libraries (if any)
├── web/                  # Frontend React application
│   ├── public/           # Static assets
│   └── src/              # Source code
├── docs/                 # Documentation
├── configs/              # Sample configuration files
└── scripts/              # Helper scripts
```

## Plugin Rules

- Plugins must be built as Go plugins (`.so`) or communicate via WebSocket/HTTP
- Plugins should only depend on the `lawe/plugin` interfaces package to avoid tight coupling
- Plugins must implement the `Plugin` interface: `Init(config map[string]interface{}) error`, `Start() error`, `Stop() error`
- Plugins should register their hooks or routes during `Init`
- Keep plugins stateless where possible; state should be stored in the database or external store
- Plugins must handle their own logging using the provided logger from the context
- Plugins should gracefully handle errors and panics (use recovery)
- Plugins versioning: use semantic versioning in the plugin metadata
- The host application will load plugins from the `plugins/` directory at startup

This file is intended for all AI coding assistants.

Compatible with:
- Claude Code
- OpenAI Codex
- Gemini CLI
- Cursor
- Windsurf
- Copilot