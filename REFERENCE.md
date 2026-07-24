# Lawe Project Reference

## Overview
Lawe (Lightweight Administration & Workstation Engine) is an open-source distributed infrastructure control plane for managing workstations, servers, virtual machines, and container hosts from a single dashboard.
Inspired by the Javanese word "lawe" (thread), Lawe connects every managed node through a lightweight, secure communication layer—just as a spider controls its web through interconnected threads.

## Architecture
```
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

## Technology Stack
- **Backend**: Go
- **Frontend**: React
- **Database**: PostgreSQL
- **Messaging**: NATS
- **Containerization**: Docker

## Documentation
- `docs/DEVELOPMENT.md` – Development setup and guidelines
- `docs/ARCHITECTURE.md` – Detailed architecture
- `docs/API.md` – REST API and WebSocket reference
- `docs/PLUGIN.md` – Plugin system guide
- `docs/SECURITY.md` – Security practices

## Philosophy
> Every node is independent.  
> Every node is connected.  
> **One thread controls them all.**

## License
MIT License

## Quick Reference
- **Dashboard**: Central UI for monitoring and managing nodes
- **Gateway**: Handles REST/WebSocket communication, auth, and routing
- **NATS Bus**: Lightweight, high-performance messaging backbone
- **Agent**: Lightweight cross-platform agent running on each managed node
- **Features**:
  - Secure remote command execution
  - Live terminal streaming
  - Event-driven architecture
  - Job queue and scheduler
  - Plugin system
  - Self-hosted

## Development Setup (Typical)
1. Clone repository
2. Ensure Go, Node.js/npm, PostgreSQL, Docker, and NATS are installed
3. Configure `.env` with database and NATS credentials
4. Run migrations: `go run ./cmd/migrate` (or equivalent)
5. Start services: `docker-compose up -d` (if using compose) or manually start NATS, Postgres
6. Build and run backend: `go run ./cmd/gateway`
7. Build and run frontend: `npm start` (in web directory)
8. Register agents on nodes: `./agent -server <gateway-url> -token <token>`

## Common Tasks
- **Adding a Node**: Deploy agent binary, configure with gateway URL and token
- **Creating a Plugin**: Follow `docs/PLUGIN.md` to extend functionality via Go plugins or WebSocket endpoints
- **Executing Commands**: Use dashboard or API to send commands to nodes via NATS
- **Monitoring**: View real-time logs and metrics in dashboard
- **Scheduling Jobs**: Use built-in job scheduler via API or dashboard

## Troubleshooting
- **Agent Connection Issues**: Verify NATS connectivity, token validity, and firewall rules
- **Dashboard Not Loading**: Check backend logs, ensure WebSocket proxying is configured correctly
- **Job Failures**: Inspect job logs in dashboard; check agent logs for execution details

## Contributing
1. Fork repository
2. Create feature branch (`git checkout -b feature/awesome-feature`)
3. Commit changes (`git commit -am 'Add feature'`)
4. Push to branch (`git push origin feature/awesome-feature`)
5. Open Pull Request

## Contact
Maintained by Kalamangga.Net Repository