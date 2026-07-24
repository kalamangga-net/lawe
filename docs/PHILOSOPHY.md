# Lawe Philosophy

> Every node is independent.
> Every node is connected.
> **One thread controls them all.**

Lawe is inspired by the Javanese word "_lawe_" (thread), symbolizing how a single thread can connect and control an entire web, much like how a spider manages its web.

## Core Principles

### Independence
Each managed node runs a lightweight agent that operates autonomously. The agent can function independently, executing tasks and making decisions based on local conditions when disconnected from the central dashboard.

### Connection
Despite their independence, nodes remain connected through a secure, high-performance messaging backbone (NATS). This connection enables real-time communication, command execution, and telemetry streaming.

### Centralized Control
A single dashboard provides a unified view and control plane for all connected nodes. Through this dashboard, administrators can execute commands, monitor status, schedule jobs, and manage plugins across the entire infrastructure.

## Design Tenets

- **Simplicity**: The system should be easy to install, configure, and use.
- **Performance**: Low latency and high throughput for real-time operations.
- **Security**: Secure by design, with strong authentication and encryption.
- **Extensibility**: A plugin system allows for extending functionality without modifying core code.
- **Reliability**: Built to handle network partitions and node failures gracefully.

## Community and Collaboration

Lawe is open-source and community-driven. We believe in transparent development, inclusive collaboration, and sharing knowledge freely.