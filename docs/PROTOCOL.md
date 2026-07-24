# Lawe Communication Protocol

This document describes the communication protocol used between Lawe components.

## Overview

Lawe uses a combination of REST API, WebSocket, and NATS messaging for communication between the dashboard, gateway, and agents.

## NATS Messaging

Agents subscribe to specific subjects to receive commands and publish results.

### Subject Structure

- `lawe.agent.<agent-id>.command` - For sending commands to a specific agent
- `lawe.agent.<agent-id>.result` - For publishing command results
- `lawe.agent.<agent-id>.event` - For publishing agent events (heartbeat, status)

### Message Format

Messages are JSON encoded.

Example command message:
```json
{
  "command_id": "uuid",
  "command": "shell",
  "args": ["ls", "-la"],
  "timeout": 30
}
```

Example result message:
```json
{
  "command_id": "uuid",
  "status": "success",
  "output": "...",
  "exit_code": 0
}
```

## REST API

The gateway exposes a REST API for dashboard and external clients.

### Authentication

API endpoints require authentication via JWT token.

### Endpoints

- `GET /agents` - List connected agents
- `POST /agents/{id}/command` - Send a command to an agent
- `GET /jobs` - List jobs
- `POST /jobs` - Create a new job

## WebSocket

Real-time updates are streamed via WebSocket.

### Topics

- `agent.status` - Agent connection/disconnection events
- `job.update` - Job status updates
- `log.stream` - Real-time log streaming

## Security

All communication between components is encrypted using TLS where applicable.
NATS can be configured with TLS authentication.