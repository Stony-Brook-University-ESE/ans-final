# Color-to-Voice Container Dockerfile
# This file defines how to build a Docker image for our C application

# Educational Note:
# A Dockerfile is like a recipe for creating a container image.
# Each line is an instruction that Docker follows to build the environment.

# Base Image: Start with an official Ubuntu runtime
# Why Ubuntu? 
# - Well-supported, stable Linux distribution
# - Excellent package management with apt
# - Widely used in production environments
FROM ubuntu:24.04

# Metadata: Document what this image is for
LABEL maintainer="SBU 102 Course"
LABEL description="Color-to-Voice Container for learning Docker, C programming, and APIs"
LABEL version="1.0"

# Install system dependencies and development tools
# Why do we need these?
# - build-essential: GCC compiler, Make, and essential build tools
# - libcurl4-openssl-dev: HTTP client library for API calls
# - libjson-c-dev: JSON parsing library for API responses
# - curl: For API testing and health checks
# - ffmpeg: For audio file processing
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    libcurl4-openssl-dev \
    libjson-c-dev \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Set working directory inside the container
# Why /app? It's a common convention for application code
WORKDIR /app

# Copy source code and build configuration
# Why copy everything? C projects need headers, source files, and Makefile
COPY . .

# Compile the C application using Make
# Why use Make? It handles complex compilation with dependencies
# The Makefile contains the compilation instructions
RUN make clean && make compile

# Create a non-root user for security
# Why not run as root? Security best practice - limit privileges
RUN useradd --create-home --shell /bin/bash app && \
    chown -R app:app /app && \
    chmod +x /app/main
USER app

# Expose port (documentation only - doesn't actually open ports)
# This tells other developers which port the app uses
EXPOSE 8080

# Default command to run when container starts
# Run our compiled C program
CMD ["./main"]

# Educational Notes:
#
# Docker Concepts Demonstrated Here:
# 1. LAYERED ARCHITECTURE: Each instruction creates a new layer
# 2. LAYER CACHING: Docker reuses layers that haven't changed
# 3. LEAST PRIVILEGE: Running as non-root user
# 4. BUILD OPTIMIZATION: Install dependencies before copying code
#
# C-specific Best Practices:
# - Use build-essential for complete C development environment
# - Install development headers (-dev packages) for libraries
# - Compile during build process, not at runtime
# - Create executable with proper permissions
#
# This Dockerfile creates a complete, secure, optimized container
# for our Color-to-Voice C application!