#!/bin/bash

# Color-to-Voice Container Setup Script
# This script securely configures your API credentials

echo "Color-to-Voice Container Setup!"
echo "================================="
echo
echo "This script will help you securely configure your API credentials."
echo "Your API key will be stored locally in a .env file that won't be"
echo "committed to Git (it's listed in .gitignore for security)."
echo

# Security Check: Make sure .gitignore exists and includes .env
if [ ! -f ".gitignore" ]; then
    echo "Creating .gitignore file..."
    cat > .gitignore << EOF
# Environment variables and secrets
.env
.env.local
.env.*.local

# C/C++ compiled objects and executables
*.o
*.out
*.exe
main
color-to-voice
__pycache__/
*.py[cod]
*\$py.class
*.so
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
pip-wheel-metadata/
share/python-wheels/
*.egg-info/
.installed.cfg
*.egg
MANIFEST

# Docker
.dockerignore

# Audio files (generated outputs)
*.wav
*.mp3
output.*

# IDE
.vscode/settings.json
.idea/

# OS
.DS_Store
Thumbs.db
EOF
    echo "Created .gitignore file"
elif ! grep -q ".env" .gitignore; then
    echo "" >> .gitignore
    echo "# Environment variables and secrets" >> .gitignore
    echo ".env" >> .gitignore
    echo ".env.local" >> .gitignore
    echo ".env.*.local" >> .gitignore
    echo "Added .env to .gitignore"
else
    echo "gitignore already configured for .env files"
fi

echo

# API Key Configuration
echo "API Key Setup"
echo "=============="
echo "For this lab, you'll need a text-to-speech API key."
echo "Common options:"
echo "  • ElevenLabs (https://elevenlabs.io/)"
echo "  • OpenAI (https://openai.com/api/)"
echo "  • Google Cloud Text-to-Speech"
echo "  • Amazon Polly"
echo
echo "Educational Note:"
echo "API keys are like passwords for services. They should NEVER be"
echo "committed to Git repositories. That's why we use .env files."
echo

# Get API key from user
read -p "Enter your text-to-speech API key: " -s API_KEY
echo
echo

# Validate that something was entered
if [ -z "$API_KEY" ]; then
    echo "No API key provided. You can run this script again later."
    echo "   Or manually create a .env file with: TTS_API_KEY=your_key_here"
    exit 1
fi

# Create the .env file
cat > .env << EOF
# Color-to-Voice Container Environment Variables
# This file contains sensitive information and should NOT be committed to Git

# Text-to-Speech API Configuration
TTS_API_KEY=${API_KEY}

# Optional: Specify which TTS service you're using
# Uncomment and modify as needed:
# TTS_SERVICE=elevenlabs
# TTS_VOICE_ID=21m00Tcm4TlvDq8ikWAM

# Application Configuration
# You can modify these if needed
APP_NAME=color-to-voice-container
DEBUG_MODE=true
OUTPUT_FORMAT=wav

# Educational Notes:
# 
# Environment Variables Best Practices:
# 1. Use UPPERCASE_WITH_UNDERSCORES naming convention
# 2. Group related variables together
# 3. Include comments explaining what each variable does
# 4. Never commit this file to version control
# 5. Provide a .env.example file for other developers
#
# Why use .env files?
# • Separation of code and configuration
# • Different settings for development/production
# • Security: keeps secrets out of source code
# • Easy to change without modifying code
EOF

echo "Environment file created successfully!"
echo "   Your API key is now stored in .env (git-ignored)"
echo

# Verify Docker is available
echo "Checking Docker availability..."
if command -v docker &> /dev/null; then
    echo "Docker is available"
    
    # Check if Docker daemon is running
    if docker info &> /dev/null; then
        echo "Docker daemon is running"
    else
        echo "Docker is installed but daemon might not be running"
        echo "   This is normal in Codespaces - Docker will start when needed"
    fi
else
    echo "Docker not found - please check your devcontainer configuration"
fi

echo

# Verify C development environment
echo "Checking C development environment..."
if command -v gcc &> /dev/null; then
    echo "GCC compiler is available"
    gcc --version | head -1
else
    echo "GCC not found - please check your devcontainer configuration"
fi

if command -v make &> /dev/null; then
    echo "Make build system is available"
else
    echo "Make not found - please check your devcontainer configuration"
fi

echo

# Next Steps
echo "Setup Complete! Next Steps:"
echo "============================"
echo "1. Complete the missing parts in docker-compose.yml"
echo "2. Complete the missing parts in Makefile"  
echo "3. Complete the missing parts in main.c"
echo "4. Run 'make run' to test your application"
echo
echo "Remember: Use the three-phase approach from Week 10:"
echo "   1. Ask AI to understand requirements"
echo "   2. Code it yourself"
echo "   3. Use AI to debug issues"
echo
echo "Good luck!"