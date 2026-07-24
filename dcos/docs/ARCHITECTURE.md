# Architecture Overview

Lawe follows a modular, event-driven architecture designed for scalability and resilience.

## Components

### Dashboard (Web UI)
- Built with React
- Provides real-time visibility and control over all connected nodes
- Communicates with the Gateway via REST API and WebSocket

### Lawe Gateway
- Core service written in Go
- Handles authentication, authorization, API routing, and WebSocket connections
- Publishes/subscribes to NATS subjects for agent communication
- Persists configuration and job metadata to PostgreSQL

### NATS Messaging System
- High-performance, lightweight messaging backbone
- Enables loosely-coupled, real-time communication between Gateway and Agents
- Uses subject-based publishing (e.g., `agent.<id>.cmd`, `agent.<id>.event`)

### Agent
- Lightweight, cross-platform daemon (Go)
- Runs on each managed node (workstation, server, VM, container host)
- Maintains persistent NATS connection to the Gateway
- Executes commands, reports status, streams logs, and supports plugins

### Data Store
- PostgreSQL stores user data, node inventory, job schedules, plugin metadata, and audit logs

### Plugins
- Extend functionality via Go plugins (server-side) or WebSocket endpoints (agent-side)
- See [PLUGIN.md](./PLUGIN.md) for details

## Data Flow Example: Command Execution
1. User issues command via Dashboard → Gateway REST API
2. Gateway validates request, stores job record, publishes command to `agent.{node-id}.cmd`
3. Agent receives command, executes it, streams stdout/stderr back via `agent.{node-id}.event`
4. Gateway forwards events to subscribed Dashboard clients via WebSocket
5. Job result stored in PostgreSQL for history

## Security Overview
- All NATS connections are TLS-encrypted
- Authentication via JWT tokens issued by Gateway
- Agents authenticate using pre-shared tokens or mutual TLS
- Role-based access control (RBAC) in Gateway API

See [SECURITY.md](./SECURITY.md) for full details.