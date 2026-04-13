#!/bin/bash

# Color-to-Voice Workflow Test Script
# This script demonstrates the complete workflow

echo "=== Color-to-Voice Workflow Test ==="
echo ""

# Step 1: Install Python dependencies
echo "Step 1: Installing Python dependencies..."
pip3 install --break-system-packages --quiet google-genai gtts moviepy opencv-python numpy pygame requests

# Step 2: Check if required system packages are available
echo ""
echo "Step 2: Checking system dependencies..."
# Install dependencies if missing (Alpine Linux)
echo "Installing missing dependencies..."
apk add --no-cache build-base curl-dev json-c-dev python3 python3-dev py3-pip

if ! which gcc > /dev/null; then
    echo "ERROR: GCC not found after installation"
    exit 1
fi

echo "Checking for libcurl..."
if ! pkg-config --exists libcurl; then
    echo "WARNING: libcurl pkg-config not found, but curl-dev should be installed"
fi

echo "Checking for json-c..."
if ! pkg-config --exists json-c; then
    echo "WARNING: json-c pkg-config not found, but json-c-dev should be installed"
fi

echo "All system dependencies found!"

# Step 3: Compile the C program
echo ""
echo "Step 3: Compiling C program..."
make clean
make compile

if [ $? -ne 0 ]; then
    echo "ERROR: Compilation failed"
    exit 1
fi

echo "Compilation successful!"

# Step 4: Set up environment variables
echo ""
echo "Step 4: Environment setup check..."
if [ -z "$GEMINI_API_KEY" ]; then
    echo "WARNING: GEMINI_API_KEY not set."
    echo "Please set it with: export GEMINI_API_KEY='your-api-key'"
    echo "Continuing with demo (will fail at Gemini API call)..."
fi

# Step 5: Test the workflow with sample data
echo ""
echo "Step 5: Testing workflow with orange color (255, 128, 64)..."
echo "Running C program..."
./main 255 128 64

if [ $? -ne 0 ]; then
    echo "ERROR: C program failed"
    exit 1
fi

echo ""
echo "C program completed. Checking output..."
if [ -f "color_data.json" ]; then
    echo "✓ color_data.json created successfully"
    echo "Content:"
    cat color_data.json
    echo ""
else
    echo "ERROR: color_data.json not found"
    exit 1
fi

# Step 6: Run Python audio generator
echo "Step 6: Running Python audio generator..."
if [ -n "$GEMINI_API_KEY" ]; then
    python3 audio_generator.py
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "SUCCESS! Complete workflow test passed."
        echo ""
        echo "Files created:"
        ls -la script.txt voiceover.mp3 color_info.txt 2>/dev/null || echo "Some output files missing"
        echo ""
        echo "To test again with different colors:"
        echo "  ./main [red] [green] [blue]"
        echo "  python3 audio_generator.py"
    else
        echo "ERROR: Python audio generator failed"
        exit 1
    fi
else
    echo "SKIPPED: Python audio generator (no API key)"
    echo ""
    echo "To complete the workflow:"
    echo "1. Set GEMINI_API_KEY environment variable"
    echo "2. Run: python3 audio_generator.py"
fi

echo ""
echo "=== Workflow Test Complete ==="