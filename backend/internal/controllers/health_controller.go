package controllers

import (
	"time"

	"github.com/gofiber/fiber/v2"
)

// HealthCheck returns the current status of the API.
// GET /api/health
func HealthCheck(c *fiber.Ctx) error {
	return c.Status(fiber.StatusOK).JSON(fiber.Map{
		"status":    "ok",
		"service":   "win-backend",
		"timestamp": time.Now().UTC().Format(time.RFC3339),
	})
}
