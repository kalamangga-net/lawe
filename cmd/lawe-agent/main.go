package main

import (
	"log"
	"os"
	"os/signal"
	"syscall"

	"github.com/kalamangga-net/lawe/internal/config"
)

func main() {
	// Load configuration
	cfg := config.Load()
	log.Printf("Starting Lawe agent with config: %+v", cfg)

	// TODO: Connect to NATS, register with server, start listening for commands.
	// For now, just wait for a signal to exit.

	// Wait for interrupt signal to gracefully shutdown.
	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, syscall.SIGINT, syscall.SIGTERM)
	<-sigCh
	log.Println("Shutdown signal received, exiting...")
}
