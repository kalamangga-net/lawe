package main

import (
	"log"

	"github.com/kalamangga-net/lawe/internal/config"
)

func main() {
	// Load configuration
	cfg := config.Load()
	log.Printf("Starting Lawe server with config: %+v", cfg)

	// TODO: Initialize dependencies (database, NATS, etc.)
	// TODO: Set up HTTP router (using chi or similar)
	// TODO: Start the server

	// For now, just exit after logging to avoid hanging.
	// In a real application, we would block here until a signal to shutdown.
	log.Println("Server startup complete (placeholder).")
}
