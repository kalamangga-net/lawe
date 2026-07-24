# Configuration

Lawe can be configured through environment variables, a configuration file, or command-line flags.

## Environment Variables

The following environment variables are used to configure Lawe:

- `LAWE_DATABASE_URL`: PostgreSQL connection string (e.g., `postgres://user:pass@localhost:5432/lawe`)
- `LAWE_NATS_URL`: NATS server URL (e.g., `nats://localhost:4222`)
- `LAWE_GATEWAY_PORT`: Port for the gateway HTTP server (default: 8080)
- `LAWE_WEB_PORT`: Port for the web UI (default: 3000)
- `LAWE_LOG_LEVEL`: Log level (debug, info, warn, error) (default: info)
- `LAWE_JWT_SECRET`: Secret for signing JWT tokens
- `LAWE_AGENT_TOKEN`: Default token for agent authentication (if not using per-agent tokens)

## Configuration File

Alternatively, you can use a YAML configuration file. The default location is `./config.yaml`.

Example `config.yaml`:

```yaml
database:
  url: "postgres://user:pass@localhost:5432/lawe"

nats:
  url: "nats://localhost:4222"

gateway:
  port: 8080

web:
  port: 3000

logging:
  level: "info"

security:
  jwt_secret: "your-secret-key"
  agent_token: "default-agent-token"
```

## Command-Line Flags

The gateway and agent executables accept command-line flags that override environment variables and configuration file.

### Gateway

```bash
go run ./cmd/gateway \
  --database-url="postgres://user:pass@localhost:5432/lawe" \
  --nats-url="nats://localhost:4222" \
  --gateway-port=8080 \
  --web-port=3000 \
  --log-level=info
```

### Agent

```bash
./agent \
  --server="http://localhost:8080" \
  --token="your-agent-token" \
  --nats-url="nats://localhost:4222" \
  --log-level=info
```

## Default Values

If no configuration is provided, the following defaults are used:

- Database: `postgres://localhost:5432/lawe` (requires PostgreSQL running locally)
- NATS: `nats://localhost:4222`
- Gateway port: 8080
- Web port: 3000
- Log level: info

## Notes

- It is recommended to use environment variables or a configuration file for production deployments.
- Keep your `config.yaml` file out of version control (add it to `.gitignore`).