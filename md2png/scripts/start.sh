#!/bin/bash

# MD2PNG Service Start Script
echo "🚀 Starting MD2PNG services..."

# Check if required tools are installed
check_dependencies() {
    echo "📋 Checking dependencies..."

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

# Start services with PM2
start_services() {
    echo "🔄 Starting services with PM2..."

    # Stop any existing processes
    pm2 delete md2png-frontend md2png-backend 2>/dev/null || true

    # Start frontend
    echo "🎨 Starting frontend..."
    cd frontend
    pm2 start "pnpm dev" --name md2png-frontend --log ../logs/frontend.log --error ../logs/frontend-error.log
    cd ..

    # Start backend
    echo "🔧 Starting backend..."
    cd backend
    pm2 start "go run main.go" --name md2png-backend --log ../logs/backend.log --error ../logs/backend-error.log
    cd ..

    # Save PM2 configuration
    pm2 save

    echo "✅ Services started successfully!"
    echo "🌐 Frontend: http://localhost:5173"
    echo "🔧 Backend:  http://localhost:8080"
    echo "📊 PM2 Dashboard: pm2 monit"
}

# Create logs directory
mkdir -p logs

# Main execution
check_dependencies
install_frontend_deps
install_backend_deps
start_services

echo ""
echo "🎉 MD2PNG services are now running!"
echo "💡 Use './scripts/stop.sh' to stop all services"
echo "📊 Use 'pm2 status' to check service status"
echo "📋 Use 'pm2 logs' to view logs"