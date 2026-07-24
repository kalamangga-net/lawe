# Lawe Command Line Interface (CLI)

## Overview

Lawe provides a command-line interface (CLI) for managing the system, agents, and nodes directly from the terminal.

## Installation

The CLI is built as part of the Go build process. After building the gateway, the CLI binary is available as `lawe-cli` or can be invoked via `go run ./cmd/cli`.

## Usage

### Global Flags

- `--help`, `-h`: Show help
- `--verbose`, `-v`: Enable verbose logging
- `--config`, `-c`: Path to configuration file (default: `$HOME/.lawe/config.yaml`)

### Commands

#### `agent`

Manage agents.

```bash
lawe-cli agent list
lawe-cli agent add --name <name> --token <token> --server <server-url>
lawe-cli agent remove <agent-id>
lawe-cli agent info <agent-id>
```

#### `node`

Manage nodes (managed machines).

```bash
lawe-cli node list
lawe-cli node label add <node-id> <key>=<value>
lawe-cli node label remove <node-id> <key>
lawe-cli node drain <node-id>
lawe-cli node uncordon <node-id>
```

#### `job`

Manage jobs and job schedules.

```bash
lawe-cli job run --command "ls -la" --nodes all
lawe-cli job schedule --cron "0 * * * *" --command "backup.sh"
lawe-cli job list
lawe-cli job logs <job-id>
lawe-cli job cancel <job-id>
```

#### `plugin`

Manage plugins.

```bash
lawe-cli plugin list
lawe-cli plugin install <path-to-plugin>
lawe-cli plugin remove <plugin-name>
lawe-cli plugin enable <plugin-name>
lawe-cli plugin disable <plugin-name>
```

#### `config`

View and modify configuration.

```bash
lawe-cli config get <key>
lawe-cli config set <key> <value>
lawe-cli config list
```

#### `version`

Show version information.

```bash
lawe-cli version
```

## Configuration

The CLI uses a configuration file (default: `$HOME/.lawe/config.yaml`) to store default values for flags.

Example config:

```yaml
server: "https://lawe.example.com"
token: "your-token-here"
verbose: false
```

## Examples

### Running a command on all nodes

```bash
lawe-cli job run --command "uptime" --nodes all
```

### Scheduling a daily backup

```bash
lawe-cli job schedule --cron "0 2 * * *" --command "/backup/daily.sh"
```

### Listing nodes with a specific label

```bash
lawe-cli node list --label "role=database"
```