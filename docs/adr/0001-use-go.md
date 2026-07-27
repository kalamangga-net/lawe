# ADR 0001: Use Go for Backend Services

## Status
Accepted

## Context
We need to choose a programming language for implementing the backend services (lawe-server, lawe-agent, lawectl, and migration tool). The requirements include:
- High performance and concurrency for handling multiple agents and jobs.
- Good standard library and ecosystem for networking, JSON, and database access.
- Strong typing and good tooling for developer productivity.
- Ability to produce standalone binaries for easy deployment.

## Decision
We chose Go (Golang) version 1.25 or later for the following reasons:
- Excellent concurrency model with goroutines and channels.
- Strong standard library for HTTP, JSON, and cryptography.
- Easy cross-compilation to produce single binaries.
- Growing ecosystem with libraries for databases (PostgreSQL, NATS, etc.).
- First-class support for modules and dependency versioning.
- Built-in testing and benchmarking tools.
- The language is simple and easy to learn for new contributors.

## Consequences
### Positive
- High performance and efficient memory usage.
- Fast build times and straightforward deployment.
- Excellent standard library reduces external dependencies.
- Strong backward compatibility within Go 1.x.

### Negative
- Lack of generics (until Go 1.18, but we require 1.25 so we have generics) - actually we have generics now.
- Error handling can be verbose (but we use patterns to reduce boilerplate).
- Younger ecosystem compared to some languages (but sufficient for our needs).

## Status
Accepted

## References
- [The Go Programming Language](https://golang.org/)
- [Effective Go](https://golang.org/doc/effective_go.html)
- [Go 1.25 Release Notes](https://golang.org/doc/go1.25)