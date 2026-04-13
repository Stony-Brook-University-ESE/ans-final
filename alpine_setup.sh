#!/bin/bash

# Quick setup script for Alpine Linux environment
# Run this first to install all required dependencies

echo "=== Alpine Linux Setup for Color-to-Voice Project ==="
echo ""

echo "Installing system dependencies..."
apk add --no-cache build-base python3 python3-dev py3-pip

echo ""
echo "Installing Python dependencies..."
pip3 install --break-system-packages google-genai gtts moviepy opencv-python numpy pygame requests

echo ""
echo "Verifying installation..."
echo "GCC: $(gcc --version | head -1)"
echo "Python: $(python3 --version)"
echo "Make: $(make --version | head -1)"

echo ""
echo "Testing compilation..."
make clean
make compile

if [ $? -eq 0 ]; then
    echo "✓ Setup completed successfully!"
    echo ""
    echo "Now you can run:"
    echo "  ./main [red] [green] [blue]  # Run C program"
    echo "  python3 audio_generator.py   # Generate audio"
    echo ""
    echo "Or test the complete workflow:"
    echo "  ./test_workflow.sh"
else
    echo "❌ Compilation failed. Check the errors above."
    exit 1
fi