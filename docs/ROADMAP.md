# Lawe Roadmap

## Vision
To become the go-to lightweight, secure, and extensible platform for real-time infrastructure management and automation.

## Near Term (Next 3 Months)

### Q3 2026
- **v0.8.0 Release**
  - Stable agent API (NATS-based communication)
  - Basic dashboard with agent listing and command execution
  - Initial plugin system (Go plugins)
  - Docker-compose based development environment
  - Basic documentation (API, Architecture, Development)

### Q4 2026
- **v0.9.0 Release**
  - Job scheduler with cron-like syntax
  - Plugin marketplace (local directory-based)
  - Enhanced UI: job monitoring, plugin management
  - Improved security: JWT refresh, RBAC foundations
  - NATS JetStream for reliable message delivery
  - Windows agent support

## Mid Term (6-12 Months)

### Q1 2027
- **v1.0.0 Release**
  - Stable API (REST and WebSocket)
  - Production-ready documentation
  - High availability guide (multiple gateways)
  - Agent auto-update mechanism
  - Comprehensive test suite (>80% coverage)
  - Performance benchmarks and tuning guide

### Q2 2027
- **v1.1.0 Release**
  - WebSocket-based file transfer
  - Session recording and playback
  - Integrations: Slack, Discord webhooks for notifications
  - LDAP/Active Directory authentication
  - Audit logging to external systems (Syslog, Elasticsearch)

## Long Term (1+ Year)

### 2027-2028
- **v2.0.0 Release**
  - Distributed tracing (OpenTelemetry integration)
  - Multi-tenancy support
  - Built-in secrets management (Vault integration)
  - AI-assisted command suggestions (experimental)
  - Edge computing support (lightweight agents for IoT)
  - Service mesh integration (Istio, Linkerd)

## Ongoing
- Regular security audits and penetration testing
- Community engagement: hackathons, contributorship programs
- Performance optimization and resource usage reduction
- Documentation translation and localization
- Certification and compliance (SOC 2, ISO 27001 preparation)

## Contributing
We welcome contributions! See [DEVELOPMENT.md](DEVELOPMENT.md) for guidelines on contributing code, documentation, or reporting issues.

## License
Licensed under the MIT License. See [LICENSE](../LICENSE) for details.