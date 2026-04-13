#!/bin/bash

# Install Python Dependencies for Color-to-Voice Project
echo "=== Installing Python Dependencies ==="
echo ""

echo "Step 1: Installing basic system packages..."
apk add --no-cache python3 python3-dev py3-pip build-base

echo ""
echo "Step 2: Installing Python packages..."

# Core packages
echo "Installing google-genai..."
pip3 install --break-system-packages --no-cache-dir google-genai

echo "Installing gtts..."
pip3 install --break-system-packages --no-cache-dir gtts

echo "Installing moviepy..."
pip3 install --break-system-packages --no-cache-dir moviepy

echo "Installing additional packages..."
pip3 install --break-system-packages --no-cache-dir requests pygame

echo ""
echo "Step 3: Testing installations..."

# Test each import
python3 -c "import google.genai; print('✓ google-genai: OK')" 2>/dev/null || echo "❌ google-genai: FAILED"
python3 -c "import gtts; print('✓ gtts: OK')" 2>/dev/null || echo "❌ gtts: FAILED"
python3 -c "import moviepy; print('✓ moviepy: OK')" 2>/dev/null || echo "❌ moviepy: FAILED"
python3 -c "import requests; print('✓ requests: OK')" 2>/dev/null || echo "❌ requests: FAILED"

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Set your Gemini API key: export GEMINI_API_KEY='your-key'"
echo "2. Compile C program: make compile"
echo "3. Run workflow: ./main 255 128 64 && python3 audio_generator.py"