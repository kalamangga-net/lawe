# Plugin System

Lawe's plugin system allows extending functionality both on the Gateway (server-side) and on Agents (client-side).

## Types of Plugins

### Gateway Plugins
- Written in Go (plugin system)
- Loaded at runtime by the Gateway
- Can expose new API endpoints, consume NATS subjects, modify existing behavior
- Examples: authentication providers, storage backends, notification integrations

### Agent Plugins
- Communicate with the Agent via WebSocket or custom NATS subjects
- Can be written in any language that supports WebSocket/NATS
- Examples: custom monitoring agents, deployment tools, inventory scripts

## Plugin Structure

A plugin directory should contain:
- `plugin.yaml` – manifest (name, version, description, entrypoint, permissions)
- `README.md` – documentation
- Source code or binary

### Gateway Plugin Manifest Example
```yaml
name: slack-notifier
version: "1.0.0"
description: "Send job completion notifications to Slack"
entrypoint: plugin.so
permissions:
  - nats:pub:job.completed
  - api:post:/notifications
```

### Agent Plugin Manifest Example
```yaml
name: inventory-checker
version: "0.1.0"
description: "Collect hardware and software inventory"
entrypoint: agent-plugin.py
websocket: true
subscriptions:
  - agent.>.inventory.request
```

## Developing Gateway Plugins (Go)

1. Use the Go plugin buildmode: `go build -buildmode=plugin -o plugin.so ./plugin`
2. Implement the `plugin.Plugin` interface from `github.com/hashicorp/go-plugin` (or Lawe's wrapper)
3. Register hooks for NATS subjects, API routes, or internal events
4. Place the `.so` file in the Gateway's plugin directory (configured via `plugin_dir` in config)

## Developing Agent Plugins

Agent plugins communicate via WebSocket or NATS. The Agent provides a helper library in Go and Python.

### WebSocket Connection
- Connect to `ws://gateway:port/ws/plugin`
- Authenticate with JWT token (provided by Agent via env `PLUGIN_TOKEN`)
- Message format: JSON
  - Inbound from Agent: `{ "type": "command", "payload": { ... } }`
  - Outbound to Agent: `{ "type": "result", "payload": { ... } }`

### NATS Communication
- Subscribe to `agent.<node-id>.plugin.<plugin-name>.request`
- Publish to `agent.<node-id>.plugin.<plugin-name>.response`

## Installing Plugins

### Gateway Plugins
1. Copy the `.so` file to the Gateway's plugin directory
2. Restart the Gateway (or send SIGHUP for hot-reload if enabled)
3. The plugin will be loaded and initialized

### Agent Plugins
1. Upload via the Plugin API (`POST /plugins`) or place in Agent's plugin directory
2. Agent will detect and load the plugin on next restart (or immediately if file watcher enabled)

## Plugin API (Gateway)

Agents and plugins can interact with the Gateway via internal Go APIs or via the public API (with appropriate permissions).

See [API.md](./API.md) for details on interacting with Plugin endpoints.

## Security

Plugins run with the same privileges as the host process. Therefore:
- Only install plugins from trusted sources
- Gateway plugins run with the same permissions as the Gateway binary
- Agent plugins run with the same permissions as the Agent user

Consider using sandboxing (e.g., containers, WASM) for untrusted plugins in future versions.

## Example Plugins

See the `examples/plugins` directory for sample Gateway and Agent plugins.