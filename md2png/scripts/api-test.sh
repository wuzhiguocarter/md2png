#!/bin/bash

# MD2PNG API Test Script
echo "🧪 Testing MD2PNG API..."

# Check if services are running
check_services() {
    echo "📋 Checking services..."

    if ! curl -s http://localhost:8080/api/health > /dev/null; then
        echo "❌ Backend service is not running"
        exit 1
    fi

    if ! curl -s http://localhost:5173 > /dev/null; then
        echo "❌ Frontend service is not running"
        exit 1
    fi

    echo "✅ All services are running!"
}

# Test health endpoint
test_health() {
    echo "🏥 Testing health endpoint..."

    response=$(curl -s http://localhost:8080/api/health)
    if echo "$response" | grep -q '"status":"ok"'; then
        echo "✅ Health check passed"
    else
        echo "❌ Health check failed"
        echo "Response: $response"
        exit 1
    fi
}

# Test markdown conversion
test_conversion() {
    echo "🔄 Testing markdown conversion..."

    # Create test markdown
    test_markdown='# Test Markdown

This is a **bold** text and this is *italic*.

## Code Example

\`\`\`javascript
function hello() {
    console.log("Hello World!");
}
\`\`\`

## List

- Item 1
- Item 2
- Item 3

> This is a quote'

    # Convert to PNG
    echo "Sending conversion request..."
    response=$(curl -s -X POST http://localhost:8080/api/convert \
        -H "Content-Type: application/json" \
        -d "{\"markdown\":\"$(echo "$test_markdown" | jq -Rs .)\"}" \
        --output test-api.png \
        -w "%{http_code}")

    if [ "$response" = "200" ]; then
        echo "✅ Conversion successful!"

        # Verify PNG file
        if file test-api.png | grep -q "PNG image data"; then
            echo "✅ PNG file generated successfully"
            file_size=$(stat -f%z test-api.png 2>/dev/null || stat -c%s test-api.png 2>/dev/null)
            echo "📄 File size: $file_size bytes"
        else
            echo "❌ Invalid PNG file generated"
            rm -f test-api.png
            exit 1
        fi
    else
        echo "❌ Conversion failed with status code: $response"
        rm -f test-api.png
        exit 1
    fi

    # Clean up
    rm -f test-api.png
}

# Test error handling
test_error_handling() {
    echo "🚨 Testing error handling..."

    # Test invalid JSON
    response=$(curl -s -X POST http://localhost:8080/api/convert \
        -H "Content-Type: application/json" \
        -d '{"invalid": json}' \
        -w "%{http_code}")

    if [ "$response" = "400" ]; then
        echo "✅ Invalid JSON properly handled"
    else
        echo "❌ Invalid JSON not properly handled (status: $response)"
        exit 1
    fi

    # Test empty markdown
    response=$(curl -s -X POST http://localhost:8080/api/convert \
        -H "Content-Type: application/json" \
        -d '{"markdown":""}' \
        -w "%{http_code}")

    if [ "$response" = "500" ] || [ "$response" = "400" ]; then
        echo "✅ Empty markdown properly handled"
    else
        echo "❌ Empty markdown not properly handled (status: $response)"
        exit 1
    fi
}

# Main test execution
main() {
    echo "🚀 Starting MD2PNG API tests..."
    echo ""

    check_services
    test_health
    test_conversion
    test_error_handling

    echo ""
    echo "🎉 All API tests passed!"
    echo ""
    echo "📋 Test Summary:"
    echo "- ✅ Services are running"
    echo "- ✅ Health endpoint works"
    echo "- ✅ Markdown to PNG conversion works"
    echo "- ✅ Error handling works"
    echo ""
    echo "🌐 Application is ready for use!"
    echo "📱 Frontend: http://localhost:5173"
    echo "🔧 Backend API: http://localhost:8080"
}

# Run tests
main