#!/bin/bash

# Simple compilation test without dependencies
echo "Testing compilation without json-c and curl dependencies..."

# Try direct compilation
gcc -Wall -Wextra -std=c17 -O2 -c main.c -o main.o
if [ $? -eq 0 ]; then
    echo "✓ Object compilation successful"
    
    gcc main.o -o main
    if [ $? -eq 0 ]; then
        echo "✓ Linking successful"
        echo "✓ Compilation complete!"
        
        # Test run
        echo ""
        echo "Testing with sample data..."
        ./main 255 128 64
        
        if [ -f "color_data.json" ]; then
            echo ""
            echo "✓ JSON output created:"
            cat color_data.json
        fi
    else
        echo "❌ Linking failed"
    fi
else
    echo "❌ Object compilation failed"
    echo "Error details above"
fi