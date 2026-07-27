# Lawe

> **Lightweight Administration & Workstation Engine**
>
> **One Thread. Every Node.**

Lawe is an open-source distributed infrastructure control plane for managing workstations, servers, virtual machines, and container hosts from a single dashboard.

Inspired by the Javanese word **_lawe_** (thread), Lawe connects every managed node through a lightweight, secure communication layer—just as a spider controls its web through interconnected threads.

## Features

- Lightweight cross-platform agent
- Secure remote command execution
- Live terminal streaming
- Centralized dashboard
- Event-driven architecture
- Job queue and scheduler
- Plugin system
- Self-hosted
- REST API & WebSocket

## Architecture

```text
 Dashboard
     │
 REST API / WebSocket
     │
+───────────────+
│ Lawe Gateway  │
+───────────────+
        │
     NATS Bus
        │
 ┌──────┴──────┐
 │             │
Agent       Agent
 │             │
Node A      Node B
```

## Technology

- Go
- React
- PostgreSQL
- NATS
- Docker

## Documentation
Detailed documentation is available in the `docs/` directory:
- [Development Guide](docs/DEVELOPMENT.md)
- [Architecture](docs/ARCHITECTURE.md)
- [API Reference](docs/API.md)
- [Plugin System](docs/PLUGIN.md)
- [Security](docs/SECURITY.md)
- [Philosophy](docs/PHILOSOPHY.md)
- [Non-Goals](docs/NON_GOALS.md)
- [Roadmap](docs/ROADMAP.md)
- [CLI Reference](docs/CLI.md)
- [Comparison with Other Tools](docs/COMPARISON.md)
- [Configuration](docs/CONFIGURATION.md)
- [Architecture Decision Records (ADR)](docs/adr/)

## Philosophy

> Every node is independent.
>
> Every node is connected.
>
> **One thread controls them all.**

## License

[MIT License](LICENSE)