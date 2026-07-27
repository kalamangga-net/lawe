package config

import (
	"os"
	"time"
)

// Config holds application configuration.
type Config struct {
	Server   ServerConfig
	Database DatabaseConfig
	NATS     NATSConfig
}

// ServerConfig holds HTTP server settings.
type ServerConfig struct {
	Addr         string        // e.g., ":8080"
	ReadTimeout  time.Duration
	WriteTimeout time.Duration
	IdleTimeout  time.Duration
}

// DatabaseConfig holds PostgreSQL connection settings.
type DatabaseConfig struct {
	DSN string
}

// NATSConfig holds NATS connection settings.
type NATSConfig struct {
	URL string
}

// Load loads configuration from environment variables with defaults.
func Load() *Config {
	return &Config{
		Server: ServerConfig{
			Addr:         getEnv("SERVER_ADDR", ":8080"),
			ReadTimeout:  mustParseDuration(getEnv("SERVER_READ_TIMEOUT", "5s")),
			WriteTimeout: mustParseDuration(getEnv("SERVER_WRITE_TIMEOUT", "10s")),
			IdleTimeout:  mustParseDuration(getEnv("SERVER_IDLE_TIMEOUT", "15s")),
		},
		Database: DatabaseConfig{
			DSN: getEnv("DATABASE_DSN", "postgres://localhost:5432/lawe?sslmode=disable"),
		},
		NATS: NATSConfig{
			URL: getEnv("NATS_URL", "nats://localhost:4222"),
		},
	}
}

func getEnv(key, fallback string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return fallback
}

func mustParseDuration(s string) time.Duration {
	d, err := time.ParseDuration(s)
	if err != nil {
		panic("invalid duration: " + s)
	}
	return d
}
