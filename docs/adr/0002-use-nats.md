# ADR 0002: Use NATS for Messaging

## Status
Accepted

## Context
We need a messaging system for communication between services (lawe-server components), between server and agents, and for internal event streaming. Requirements include:
- Low latency and high throughput.
- Support for publish-subscribe and request-reply patterns.
- Reliable delivery with at-least-once guarantees.
- Lightweight and easy to deploy.
- Support for TLS and authentication.
- Good client libraries for Go and other languages.

## Decision
We chose NATS.io as our messaging system because:
- It is a lightweight, high-performance cloud-native messaging system.
- It provides publish-subscribe, request-reply, and queueing semantics out of the box.
- It has excellent official clients for Go, and many other languages.
- It is easy to run (single binary) and supports clustering for high availability.
- It supports TLS and authentication (username/password, JWT, TLS certificates).
- It is designed for cloud and edge environments, fitting our agent-based architecture.
- It has a lightweight footprint, suitable for agents on resource-constrained devices.

## Consequences
### Positive
- Low latency and high performance.
- Simple deployment and operation.
- Strong guarantees for message delivery (at-least-once) and easy to scale.
- The same NATS cluster can be used for both internal service communication and agent-server communication.

### Negative
- NATS core does not persist messages by default (ephemeral). For durable storage, we would need to use NATS JetStream (which we plan for future critical data).
- Learning curve for team members unfamiliar with NATS (but the concepts are simple).

## Status
Accepted

## References
- [NATS.io Documentation](https://docs.nats.io/)
- [NATS Go Client](https://github.com/nats-io/nats.go)
- [NATS JetStream](https://docs.nats.io/nats-concepts/jetstream) (for future persistence needs)