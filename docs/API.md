# Lawe API Reference

## Base URL
All API endpoints are prefixed with `/api/v1` unless otherwise noted.

## Authentication
Lawe uses JWT Bearer tokens. Obtain a token via `/auth/login` and include it in the `Authorization` header:
```
Authorization: Bearer <jwt-token>
```

## Endpoints

### Authentication
- `POST /auth/login` – Authenticate username/password, returns JWT
- `POST /auth/refresh` – Refresh an expired JWT
- `POST /auth/logout` – Invalidate token (client-side discard)

### Nodes
- `GET /nodes` – List all registered nodes
- `GET /nodes/{id}` – Get node details
- `POST /nodes` – Register a new node (requires agent token)
- `DELETE /nodes/{id}` – Decommission a node
- `POST /nodes/{id}/command` – Execute a command on a node
- `GET /nodes/{id}/logs` – Stream logs for a node (WebSocket endpoint: `/ws/nodes/{id}/logs`)

### Jobs
- `GET /jobs` – List jobs with filtering
- `GET /jobs/{id}` – Get job details
- `POST /jobs` – Schedule a new job
- `PUT /jobs/{id}` – Update job (e.g., reschedule, cancel)
- `DELETE /jobs/{id}` – Delete job

### Plugins
- `GET /plugins` – List installed plugins
- `GET /plugins/{id}` – Get plugin manifest and config
- `POST /plugins` – Upload and install a plugin
- `PUT /plugins/{id}` – Update plugin configuration
- `DELETE /plugins/{id}` – Uninstall plugin

### System
- `GET /system/health` – Health check endpoint
- `GET /system/metrics` – Prometheus metrics
- `GET /system/version` – Version and build info

## WebSocket API
Real-time communication uses WebSocket connections to `/ws/{endpoint}`.

### Agent Connection
Agents connect to `/ws/agent` with a token and receive:
- `cmd`: Execute command payload
- `event`: Stream stdout/stderr, status updates

### Dashboard Subscription
Dashboard clients subscribe to:
- `/ws/nodes/{id}/logs` – Live log stream
- `/ws/events` – Cluster-wide events (node join/leave, job completed)

## Error Responses
All errors return JSON:
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable description"
  }
}
```
Common codes: `UNAUTHORIZED`, `INVALID_INPUT`, `NOT_FOUND`, `INTERNAL_ERROR`.

## Rate Limiting
API endpoints are rate-limited per API key/IP. Headers:
- `X-RateLimit-Limit`
- `X-RateLimit-Remaining`
- `X-RateLimit-Reset`

See [SECURITY.md](./SECURITY.md) for authentication and transport security details.