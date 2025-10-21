#!/bin/bash

# MD2PNG Verification Script
echo "🔍 Verifying MD2PNG installation..."

# Check if required tools are installed
check_dependencies() {
    echo "📋 Checking dependencies..."

    local missing=()

    if ! command -v node &> /dev/null; then
        missing+=("node")
    fi

    if ! command -v go &> /dev/null; then
        missing+=("go")
    fi

    if ! command -v pnpm &> /dev/null; then
        missing+=("pnpm")
    fi

    if ! command -v pm2 &> /dev/null; then
        missing+=("pm2")
    fi

    if ! command -v pandoc &> /dev/null; then
        missing+=("pandoc")
    fi

    if ! command -v pdftoppm &> /dev/null; then
        missing+=("pdftoppm")
    fi

    if [ ${#missing[@]} -ne 0 ]; then
        echo "❌ Missing dependencies: ${missing[*]}"
        echo "Please install the missing tools and try again."
        exit 1
    fi

    echo "✅ All dependencies are installed!"
}

# Check project structure
check_project_structure() {
    echo "📁 Checking project structure..."

    local required_files=(
        "frontend/package.json"
        "frontend/src/App.tsx"
        "frontend/vite.config.ts"
        "backend/main.go"
        "backend/go.mod"
        "scripts/start.sh"
        "scripts/stop.sh"
        "scripts/test.sh"
    )

    for file in "${required_files[@]}"; do
        if [ ! -f "$file" ]; then
            echo "❌ Missing required file: $file"
            exit 1
        fi
    done

    echo "✅ Project structure is valid!"
}

# Test frontend build
test_frontend() {
    echo "🎨 Testing frontend..."
    cd frontend

    if ! pnpm install; then
        echo "❌ Frontend dependency installation failed"
        exit 1
    fi

    if ! pnpm build; then
        echo "❌ Frontend build failed"
        exit 1
    fi

    cd ..
    echo "✅ Frontend test passed!"
}

# Test backend
test_backend() {
    echo "🔧 Testing backend..."
    cd backend

    if ! go mod tidy; then
        echo "❌ Backend dependency installation failed"
        exit 1
    fi

    if ! go build -o test-server main.go; then
        echo "❌ Backend build failed"
        exit 1
    fi

    rm -f test-server
    cd ..
    echo "✅ Backend test passed!"
}

# Test scripts
test_scripts() {
    echo "📜 Testing scripts..."

    if [ ! -x "scripts/start.sh" ]; then
        echo "❌ start.sh is not executable"
        exit 1
    fi

    if [ ! -x "scripts/stop.sh" ]; then
        echo "❌ stop.sh is not executable"
        exit 1
    fi

    if [ ! -x "scripts/test.sh" ]; then
        echo "❌ test.sh is not executable"
        exit 1
    fi

    echo "✅ Scripts are executable!"
}

# Main verification
main() {
    echo "🚀 Starting MD2PNG verification..."
    echo ""

    check_dependencies
    check_project_structure
    test_frontend
    test_backend
    test_scripts

    echo ""
    echo "🎉 All checks passed! Your MD2PNG installation is ready to use."
    echo ""
    echo "📋 Next steps:"
    echo "1. Start the application: ./scripts/start.sh"
    echo "2. Open your browser and navigate to http://localhost:5173"
    echo "3. Start converting your Markdown to PNG!"
    echo ""
    echo "🧪 To run tests: ./scripts/test.sh"
    echo "📚 For documentation: see USAGE.md and PROJECT_GUIDE.md"
}

# Run verification
main