#!/bin/bash

# MD2PNG Service Stop Script
echo "🛑 Stopping MD2PNG services..."

# Stop PM2 processes
echo "🔄 Stopping PM2 processes..."
pm2 delete md2png-frontend md2png-backend 2>/dev/null || true

# Clean up
echo "🧹 Cleaning up..."
pm2 save

echo "✅ All services stopped successfully!"
echo ""
echo "💡 Use './scripts/start.sh' to restart services"
echo "📊 Use 'pm2 list' to see all PM2 processes"