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

- [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- [docs/API.md](docs/API.md)
- [docs/PLUGIN.md](docs/PLUGIN.md)
- [docs/SECURITY.md](docs/SECURITY.md)
- [docs/PHILOSOPHY.md](docs/PHILOSOPHY.md)
- [docs/NON_GOALS.md](docs/NON_GOALS.md)
- [docs/ROADMAP.md](docs/ROADMAP.md)
- [docs/CLI.md](docs/CLI.md)
- [docs/COMPARISON.md](docs/COMPARISON.md)
- [docs/CONFIGURATION.md](docs/CONFIGURATION.md)

## Philosophy

> Every node is independent.
>
> Every node is connected.
>
> **One thread controls them all.**

## License

[MIT License](LICENSE)
