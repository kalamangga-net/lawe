# ADR 0005: Plugin Architecture

## Status
Accepted

## Context
The Lawe system needs to be extensible to allow adding new functionalities without modifying the core codebase. This includes:
- Custom job executors for lawe-agent
- Custom middleware or handlers for lawe-server
- Custom authentication providers
- Custom storage backends

We considered several plugin mechanisms:
- Go plugins (using the `plugin` package)
- gRPC-based plugins
- NATS-based plugins (message-driven)
- Scripting languages (e.g., Lua, WebAssembly)

## Decision
We adopted a hybrid plugin architecture:
1. **Core Plugins (Go plugins)**: For performance-critical, tightly integrated components (e.g., custom job executors, storage drivers) that run in the same process as lawe-server or lawe-agent. These are loaded using Go's `plugin` package.
2. **External Plugins (NATS/gRPC)**: For language-agnostic extensions or plugins that run in separate processes, communicating via NATS (for event-driven) or gRPC (for synchronous requests).

### Core Plugins (Go plugins)
- Defined by Go interfaces (e.g., `Executor`, `StorageDriver`, `AuthProvider`).
- Loaded at startup from a configured plugin directory.
- Must be built with the same Go version and toolchain as the host application.
- Limited to Linux/macOS (Windows support is limited in Go plugins).

### External Plugins
- Communicate via predefined NATS subjects or gRPC services.
- Can be written in any language.
- Registered via a registration API (NATS or gRPC).
- Suitable for long-running integrations, external services, or polyglot environments.

## Consequences
### Positive
- Flexibility to choose the right plugin type for the use case.
- Core plugins offer high performance and tight integration.
- External plugins enable language flexibility and isolation.
- Clear separation of concerns between core and extensions.

### Negative
- Go plugins have platform and version constraints.
- External plugins introduce latency (network) and complexity in deployment.
- Need to maintain plugin contracts (interfaces or API schemas).

## Mitigations
- Document Go plugin build requirements (same Go version, OS, arch).
- Provide SDKs for external plugins (in Go, Python, etc.).
- Use versioning for plugin contracts.

## Status
Accepted

## References
- [Go Plugins](https://golang.org/pkg/plugin/)
- [NATS.io](https://nats.io)
- [gRPC](https://grpc.io/)