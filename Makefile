# Makefile for Color-to-Voice Container
# Automates common development tasks with simple commands

# Educational Note:
# Makefiles automate complex command sequences into simple, memorable commands.
# Instead of remembering long compilation and Docker commands, just type 'make run'!

# Default target: What runs when you just type 'make'
.DEFAULT_GOAL := help

# Variables: Define reusable values
PROJECT_NAME := color-to-voice-container
DOCKER_IMAGE := $(PROJECT_NAME):latest
CONTAINER_NAME := color-voice-app
EXECUTABLE := main

# C compilation settings
CC := gcc
CFLAGS := -Wall -Wextra -std=c17 -O2
LIBS :=
SRCDIR := .
SOURCES := $(wildcard $(SRCDIR)/*.c)
OBJECTS := $(SOURCES:.c=.o)

# Help: Display available commands
help:
	@echo "Color-to-Voice Container - Available Commands:"
	@echo "=============================================="
	@echo ""
	@echo "Setup Commands:"
	@echo "  setup     - Run the initial setup script (API keys, etc.)"
	@echo "  deps      - Install system dependencies"
	@echo ""
	@echo "Build Commands:"
	@echo "  compile   - Compile the C application"
	@echo "  clean     - Remove compiled objects and executables"
	@echo ""
	@echo "Development Commands:"
	@echo "  build     - Build the Docker image"
	@echo "  run       - Start the application  (YOU NEED TO COMPLETE THIS!)"
	@echo "  test      - Run a test with sample input"
	@echo ""
	@echo "Maintenance Commands:"  
	@echo "  docker-clean - Remove containers and images"
	@echo "  logs      - View application logs"
	@echo "  shell     - Open a shell inside the container"
	@echo ""
	@echo "Educational Note:"
	@echo "Each command is a 'target' that runs specific actions."
	@echo "Makefiles make complex operations simple and memorable!"

# Setup: Run the initial configuration script
setup:
	@echo "Running initial setup..."
	./setup.sh

# Deps: Install system dependencies (for local development)
deps:
	@echo "Installing system dependencies..."
	sudo apt-get update
	sudo apt-get install -y build-essential libcurl4-openssl-dev libjson-c-dev curl

# Compile: Build the C application
compile: $(EXECUTABLE)
	@echo "Compilation complete! Executable: $(EXECUTABLE)"

# Individual object compilation rule
%.o: %.c
	@echo "Compiling $<..."
	$(CC) $(CFLAGS) -c $< -o $@

# Main executable linking rule
$(EXECUTABLE): $(OBJECTS)
	@echo "Linking executable..."
	$(CC) $(OBJECTS) $(LIBS) -o $(EXECUTABLE)
	@echo "Build successful: $(EXECUTABLE)"

# Clean: Remove compiled objects and executables  
clean:
	@echo "Cleaning compiled files..."
	-rm -f $(OBJECTS) $(EXECUTABLE)
	-rm -f *.wav *.mp3 output.*
	@echo "Clean complete!"

# Dependencies check
check-deps:
	@echo "Checking build dependencies..."
	@which gcc >/dev/null || (echo "Error: GCC not found"; exit 1)
	@pkg-config --exists libcurl || (echo "Error: libcurl not found"; exit 1) 
	@pkg-config --exists json-c || (echo "Error: libjson-c not found"; exit 1)
	@echo "All dependencies found!"

# Build: Create the Docker image
build: check-deps
	@echo "Building Docker image: $(DOCKER_IMAGE)"
	docker build -t $(DOCKER_IMAGE) .
	@echo "Build complete! Image: $(DOCKER_IMAGE)"

# Run: Start the application
# YOUR TASK: Complete this target!
# 
# Currently this target is incomplete. You need to add the command
# that starts the application using docker-compose.
#
# Hints:
# 1. Use docker-compose to start the services
# 2. Look at the docker-compose.yml file to understand the service name
# 3. The command should start the container and show the output
# 4. Common docker-compose commands: up, down, build, logs
run:
	@echo "Starting Color-to-Voice Container..."
	# TODO: Add the docker-compose command here
	# Replace the line below with the correct docker-compose command:
	@echo "NOT IMPLEMENTED YET - You need to complete this target!"
	@echo "Hint: Use 'docker-compose up' with appropriate flags"
	# YOUR COMMAND HERE:
	
# Test: Run the application with sample input
test: compile
	@echo "Testing with sample RGB values..."
	@echo "Input: RGB(255, 128, 64) - Nice orange color"
	./$(EXECUTABLE) 255 128 64
	@echo "Test complete! Check for output.wav file"

# Test-docker: Run test in Docker container 
test-docker: build
	@echo "Testing with sample RGB values in Docker..."
	@echo "Input: RGB(255, 128, 64) - Nice orange color"
	docker run --rm \
		--env-file .env \
		-v $(PWD):/app \
		$(DOCKER_IMAGE) \
		./main 255 128 64
	@echo "Docker test complete! Check for output.wav file"

# Docker-clean: Remove containers and images (cleanup)
docker-clean:
	@echo "Cleaning up Docker containers and images..."
	# Stop and remove containers
	-docker-compose down --volumes --remove-orphans
	
	# Remove the application container if it exists
	-docker stop $(CONTAINER_NAME) 2>/dev/null || true
	-docker rm $(CONTAINER_NAME) 2>/dev/null || true
	
	# Remove the Docker image
	-docker rmi $(DOCKER_IMAGE) 2>/dev/null || true
	
	# Clean up unused Docker resources
	docker system prune -f
	
	@echo "Cleanup complete!"

# Logs: View application logs
logs:
	@echo "Viewing application logs..."
	docker-compose logs -f color-to-voice

# Shell: Open an interactive shell inside the container
shell:
	@echo "Opening shell in container..."
	docker run --rm -it \
		--env-file .env \
		-v $(PWD):/app \
		$(DOCKER_IMAGE) \
		/bin/bash

# Restart: Stop and start the application
restart: docker-clean run

# Status: Show container status
status:
	@echo "Container Status:"
	@echo "==================="
	docker-compose ps

# Debug: Compile and run locally for debugging
debug: compile
	@echo "Starting in debug mode (local execution)..."
	@echo "Make sure you have 'source .env' or export TTS_API_KEY=your_key"
	gdb ./$(EXECUTABLE)

# Install-local: Install dependencies and compile locally
install-local: deps compile
	@echo "Local installation complete!"
	@echo "You can now run: ./$(EXECUTABLE)"

# All: Build everything
all: clean compile build
	@echo "All targets completed successfully!"

# Phony targets: These don't create files
.PHONY: help setup deps compile clean build run test test-docker docker-clean logs shell restart status debug install-local all check-deps

# Educational Notes:
#
# What is a Makefile?
# Automation tool that runs commands based on "targets"
# Each target can have dependencies and commands
# Simplifies complex workflows into memorable commands
#
# Makefile Syntax:
# target: dependencies
#     command (must be indented with TAB, not spaces!)
#
# Special symbols:
# @ - Don't echo the command, just run it
# - - Continue even if command fails
# $(VAR) - Use a variable
#
# C-specific Make concepts:
# CC - C compiler (gcc)
# CFLAGS - Compiler flags (-Wall, -O2, etc.)
# LIBS - Libraries to link against (-lcurl, -ljson-c)
# %.o: %.c - Pattern rule for compiling C files
#
# Why use Make for C projects?
# Handles complex compilation with dependencies
# Only recompiles changed files (incremental builds)
# Manages linking of multiple object files
# Integrates with Docker for containerized builds
# Standard tool used in professional C development
#
# Your Task:
# Complete the 'run' target by adding the correct docker-compose command!
#
# Professional Tip:
# Real C projects often have Makefiles with targets for
# testing, installation, documentation generation, etc.