package main

import (
	"bytes"
	"fmt"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"time"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

type ConvertRequest struct {
	Markdown string `json:"markdown" binding:"required"`
}

// ResponseBodyWriter is a wrapper around gin.ResponseWriter to capture response body
type ResponseBodyWriter struct {
	gin.ResponseWriter
	body *bytes.Buffer
}

func (r ResponseBodyWriter) Write(b []byte) (int, error) {
	r.body.Write(b)
	return r.ResponseWriter.Write(b)
}

// ErrorLoggingMiddleware logs response body when status code indicates error
func ErrorLoggingMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		w := &ResponseBodyWriter{
			ResponseWriter: c.Writer,
			body:           bytes.NewBufferString(""),
		}
		c.Writer = w

		c.Next()

		// Log response body for error status codes (4xx, 5xx)
		status := c.Writer.Status()
		if status >= 400 {
			log.Printf("ERROR RESPONSE [%d] %s %s - Body: %s",
				status, c.Request.Method, c.Request.RequestURI, w.body.String())
		}
	}
}

func main() {
	// Create Gin router
	r := gin.Default()

	// Add error logging middleware
	r.Use(ErrorLoggingMiddleware())

	// Configure CORS
	config := cors.DefaultConfig()
	config.AllowOrigins = []string{"http://localhost:5173", "http://127.0.0.1:5173"}
	config.AllowMethods = []string{"GET", "POST", "PUT", "DELETE", "OPTIONS"}
	config.AllowHeaders = []string{"Origin", "Content-Type", "Accept", "Authorization"}
	r.Use(cors.New(config))

	// Health check endpoint
	r.GET("/api/health", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"status":    "ok",
			"timestamp": time.Now().Unix(),
		})
	})

	// Convert markdown to PNG endpoint
	r.POST("/api/convert", convertMarkdownToPNG)

	// Start server
	fmt.Println("Server starting on port 8080...")
	log.Fatal(r.Run(":8080"))
}

func convertMarkdownToPNG(c *gin.Context) {
	var req ConvertRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		c.JSON(400, gin.H{"error": "Invalid request: " + err.Error()})
		return
	}

	// Create temporary directory
	tempDir, err := os.MkdirTemp("", "md2png-")
	if err != nil {
		c.JSON(500, gin.H{"error": "Failed to create temp directory"})
		return
	}
	defer os.RemoveAll(tempDir)

	// Write markdown to temporary file
	mdFile := filepath.Join(tempDir, "input.md")
	if err := os.WriteFile(mdFile, []byte(req.Markdown), 0644); err != nil {
		c.JSON(500, gin.H{"error": "Failed to write markdown file"})
		return
	}

	// Use a simpler approach: try pandoc with different PDF engines
	pdfFile := filepath.Join(tempDir, "output.pdf")
	// Use only xelatex for best Unicode and CJK support
	pandocCmd := exec.Command("pandoc", "-f", "markdown", "-t", "pdf", "--pdf-engine=xelatex",
	    "-V", "mainfont=PingFang SC",
		"-V", "geometry:a4paper",
		"-V", "geometry:margin=2cm",
		"-o", pdfFile, mdFile)
	log.Printf("Using xelatex engine")

	pandocCmd.Env = append(os.Environ(), "PATH=/usr/local/bin:/usr/bin:/bin:/Library/TeX/texbin", "HOME="+tempDir)

	if output, err := pandocCmd.CombinedOutput(); err != nil {
		log.Printf("Pandoc error: %v, output: %s", err, string(output))
		c.JSON(500, gin.H{"error": "Failed to convert markdown to PDF: " + err.Error()})
		return
	}

	// Convert PDF to PNG using pdftoppm
	pngFile := filepath.Join(tempDir, "output.png")
	pdftoppmCmd := exec.Command("pdftoppm", "-png", "-singlefile", pdfFile, strings.TrimSuffix(pngFile, ".png"))

	if output, err := pdftoppmCmd.CombinedOutput(); err != nil {
		log.Printf("pdftoppm error: %v, output: %s", err, string(output))
		c.JSON(500, gin.H{"error": "Failed to convert PDF to PNG: " + err.Error()})
		return
	}

	// Read the PNG file
	pngData, err := os.ReadFile(pngFile)
	if err != nil {
		c.JSON(500, gin.H{"error": "Failed to read PNG file"})
		return
	}

	// Set response headers
	c.Header("Content-Type", "image/png")
	c.Header("Cache-Control", "no-cache")
	c.Data(200, "image/png", pngData)
}