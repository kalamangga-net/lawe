# ADR 0006: Agent Communication Protocol

## Status
Accepted

## Context
The lawe-agent needs to communicate with the lawe-server to receive jobs, report status, and send telemetry. We considered several communication mechanisms:
- Direct HTTP/REST APIs
- gRPC
- NATS messaging
- WebSocket
- Custom TCP protocol

## Decision
We chose to use NATS as the primary communication mechanism between lawe-agent and lawe-server for the following reasons:
- Decouples the agent and server in space and time (asynchronous messaging).
- Built-in support for request-reply (for synchronous commands) and publish-subscribe (for events and telemetry).
- Lightweight and high-performance, suitable for agents that may run on resource-constrained devices.
- Automatic reconnection and reliable delivery (at-least-once) with acknowledgments.
- Supports TLS and authentication for secure communication over untrusted networks.
- The same NATS infrastructure is used for internal service communication (lawe-server components), so we reuse the same system.

### Specific Usage Patterns:
1. **Job Assignment**: lawe-server publishes job assignments to a subject like `lawe.job.assign.<agent_id>`. Agents subscribe to their assigned subject.
2. **Job Results**: Agents publish job results to `lawe.job.result.<job_id>` (or a generic results subject) and the server subscribed by the server.
3. **Agent Telemetry**: Agents periodically publish heartbeat and metrics to `lawe.agent.telemetry.<agent_id>`.
4. **Server Commands**: Server can send direct commands to an agent via request-reply on `lawe.agent.cmd.<agent_id>`.
5. **Agent Registration**: Agents register by publishing to `lawe.agent.register` and receive a unique agent ID in response.

## Consequences
### Positive
- Loose coupling: agents and servers can be upgraded independently as long as the protocol is maintained.
- Natural fit for distributed systems and edge computing.
- Excellent performance and low resource usage.
- Built-in handling of network partitions and reconnections.

### Negative
- Slightly more complex to trace and debug than synchronous RPC (requires correlation IDs).
- Requires careful design of subjects and message schemas.
- Messages are ephemeral by default (we rely on acknowledgments and idempotency; for critical data we may use NATS JetStream in the future).

## Status
Accepted

## References
- [NATS.io Documentation](https://docs.nats.io/)
- [NATS Go Client](https://github.com/nats-io/nats.go)
- [NATS JetStream](https://docs.nats.io/nats-concepts/jetstream) (for future persistence needs)