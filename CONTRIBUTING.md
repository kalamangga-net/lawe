# Contributing to Lawe

Thank you for considering contributing to Lawe! We welcome contributions from the community.

## How to Contribute

1. Fork the repository on GitHub.
2. Clone your fork locally.
3. Create a new branch for your feature or bug fix.
4. Make your changes.
5. Ensure your code follows the project's coding standards.
6. Add tests for your changes.
7. Run the test suite to ensure everything passes.
8. Commit your changes and push to your fork.
9. Submit a pull request to the main repository.

## Reporting Issues

Please use the issue tracker to report bugs or suggest features. When reporting a bug, please include:
- A clear and descriptive title.
- Steps to reproduce the issue.
- Expected behavior vs. actual behavior.
- Any relevant logs or screenshots.
- Your environment (OS, Go version, etc.).

## Code Style

We follow the standard Go formatting guidelines. Please run `go fmt` before submitting your code.
We also recommend using `golangci-lint` for linting.

## Development Setup

To set up a development environment:

1. Clone the repository.
2. Install Go 1.25+.
3. Install Node.js (for the web UI).
4. Run `go mod tidy` to fetch dependencies.
5. For the web UI, `cd web && npm install`.
6. Set up the required services (PostgreSQL, NATS) using Docker Compose if available.
7. Copy `.env.example` to `.env` and fill in the required values.
8. Run database migrations with `go run ./cmd/migrate`.
9. Start the gateway with `go run ./cmd/gateway`.
10. Start the web UI with `cd web && npm start`.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.