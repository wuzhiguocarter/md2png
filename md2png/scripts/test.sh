#!/bin/bash

# MD2PNG Test Script
echo "🧪 Running MD2PNG tests..."

# Check if required tools are installed
check_dependencies() {
    echo "📋 Checking test dependencies..."

    if ! command -v pnpm &> /dev/null; then
        echo "❌ pnpm is not installed. Please install it first."
        exit 1
    fi

    if ! command -v go &> /dev/null; then
        echo "❌ Go is not installed. Please install it first."
        exit 1
    fi

    if ! command -v pm2 &> /dev/null; then
        echo "❌ PM2 is not installed. Please install it first."
        exit 1
    fi

    if ! command -v pandoc &> /dev/null; then
        echo "❌ Pandoc is not installed. Please install it first."
        exit 1
    fi

    if ! command -v pdftoppm &> /dev/null; then
        echo "❌ pdftoppm is not installed. Please install it first."
        exit 1
    fi

    echo "✅ All dependencies are installed!"
}

# Install frontend dependencies
install_frontend_deps() {
    echo "📦 Installing frontend dependencies..."
    cd frontend
    pnpm install
    cd ..
}

# Install backend dependencies
install_backend_deps() {
    echo "📦 Installing backend dependencies..."
    cd backend
    go mod tidy
    cd ..
}

# Start services for testing
start_test_services() {
    echo "🔄 Starting services for testing..."

    # Stop any existing processes
    pm2 delete md2png-frontend-test md2png-backend-test 2>/dev/null || true

    # Start frontend
    echo "🎨 Starting frontend..."
    cd frontend
    pm2 start "pnpm dev" --name md2png-frontend-test --wait-ready --listen-timeout 10000
    cd ..

    # Start backend
    echo "🔧 Starting backend..."
    cd backend
    pm2 start "go run main.go" --name md2png-backend-test --wait-ready --listen-timeout 10000
    cd ..

    # Wait for services to be ready
    echo "⏳ Waiting for services to be ready..."
    sleep 5

    # Check if services are running
    if pm2 list | grep -q "md2png-frontend-test.*online" && pm2 list | grep -q "md2png-backend-test.*online"; then
        echo "✅ Services are ready!"
    else
        echo "❌ Services failed to start"
        pm2 logs md2png-frontend-test md2png-backend-test --lines 10
        cleanup_test_services
        exit 1
    fi
}

# Run E2E tests
run_e2e_tests() {
    echo "🧪 Running E2E tests..."
    cd frontend

    if pnpm test:e2e; then
        echo "✅ E2E tests passed!"
    else
        echo "❌ E2E tests failed"
        cd ..
        cleanup_test_services
        exit 1
    fi

    cd ..
}

# Cleanup test services
cleanup_test_services() {
    echo "🧹 Cleaning up test services..."
    pm2 delete md2png-frontend-test md2png-backend-test 2>/dev/null || true
}

# Create logs directory
mkdir -p logs

# Main execution
check_dependencies
install_frontend_deps
install_backend_deps
start_test_services
run_e2e_tests
cleanup_test_services

echo ""
echo "🎉 All tests completed successfully!"
echo "📊 View test reports: cd frontend && pnpm test:e2e:report"