# ADR 0003: Use PostgreSQL for Data Storage

## Status
Accepted

## Context
The Lawe system needs a reliable, ACID-compliant relational database to store job definitions, execution results, agent metadata, and configuration. We evaluated SQLite, MySQL, and PostgreSQL.

## Decision
We chose PostgreSQL because:
- ACID compliance and strong consistency.
- Advanced features like JSONB for storing flexible job parameters and results.
- Excellent performance and scalability.
- Strong open-source community and enterprise support.
- Good integration with Go via the `database/sql` driver and libraries like `pgx`.
- Supports advanced indexing, full-text search, and replication if needed later.

## Consequences
### Positive
- Reliable storage for critical job data.
- JSONB allows flexible schema for job-specific data.
- Robust tooling for backups, replication, and monitoring.
- Well-supported in Go ecosystem.

### Negative
- Slightly more complex setup than SQLite (but we use Docker Compose for dev).
- Slightly higher resource usage than SQLite, but acceptable for our use case.

## Status
Accepted

## References
- [PostgreSQL Official Documentation](https://www.postgresql.org/docs/)
- [PostgreSQL JSONB Documentation](https://www.postgresql.org/docs/current/datatype-json.html)
- [Go SQL Package](https://golang.org/pkg/database/sql/)
- [pgx Pure Go Postgres Driver](https://github.com/jackc/pgx)