# Color-to-Voice Container
## SBU 102 Week 11 Final Week: Connecting All Technologies

## What You're Building

**You're creating a real application that converts colors into spoken words.**

Here's what happens when someone runs your finished program:
1. **Input**: They give your app a color like orange (RGB: 255, 128, 64)
2. **Your Code**: Converts it to a specialized format used in electronics (RGB565: 64520)
3. **Output**: Creates an audio file that says "The RGB565 value is 64520"

### Why This Matters

**This isn't just a coding exercise - it's how real software works:**

- **Smart Displays**: Your RGB565 conversion is actually used in phone screens and IoT devices
- **Voice Interfaces**: Your API integration is how Alexa, Siri, and Google Assistant work
- **Professional Development**: Your Docker setup is how Netflix, Uber, and every major tech company deploys software

**You're building the same type of application that powers:**
- Voice assistants that read data aloud
- Embedded systems that process color data efficiently
- Cloud services that connect different technologies

### What Makes This Special

By the end of this lab, **you'll have created a complete application** that:
- Takes real input (colors)
- Processes it efficiently (bitwise operations)
- Connects to cloud services (APIs)
- Produces real output (audio files you can hear)
- Runs anywhere (Docker containers)

**Most importantly**: You'll understand how all the technologies you've learned this semester work together in real software development.

---

### Project Overview
This project demonstrates how modern software development connects multiple technologies to solve real problems. You'll build a containerized C application that converts colors to audio using every technology we've learned this semester.

**The Challenge:** Take a standard RGB color, convert it using bitwise operations, and generate an audio file saying the result - all running in a Docker container deployed via GitHub Codespaces.

---

## Technologies We're Connecting

### 1. **GitHub Codespaces**
- **What:** Cloud-based development environment
- **Why:** No local setup required, consistent environment for everyone
- **How:** Click "Use this template" → Open in Codespace → Start coding immediately

### 2. **Docker**
- **What:** Containerization technology that packages your app with its environment
- **Why:** "It works on my machine" → "It works everywhere"
- **How:** Our C application runs identically on any system that has Docker

### 3. **Bitwise Operations & RGB565 Format**
- **What:** Direct manipulation of binary data at the bit level
- **Why:** Efficient color format conversion (RGB888 → RGB565 for embedded systems)
- **How:** Using shifts (`<<`, `>>`) and bitwise OR (`|`) to pack color data

#### **Where RGB565 Is Actually Used:**

**Wearable Devices:**
- **Apple Watch Series 1-3**: Uses RGB565 for many interface elements to preserve battery
- **Fitbit devices**: Activity tracking displays and notification screens
- **Samsung Galaxy Watch**: Watchface elements and simple graphics
- **Garmin smartwatches**: GPS displays and fitness data visualization

**Mobile & Embedded Displays:**
- **Android phones**: UI elements, icons, and background graphics
- **iPhone (older models)**: iOS interface components in memory-constrained situations
- **Nintendo 3DS**: Game graphics and interface elements
- **PlayStation Portable (PSP)**: Game textures and UI components

**IoT & Smart Home Devices:**
- **Smart thermostats** (Nest, Ecobee): Temperature displays and interface graphics
- **Security cameras**: Live preview thumbnails and status indicators
- **Smart doorbells**: Video compression for low-bandwidth streaming
- **Digital photo frames**: Image display optimization

**Automotive & Industrial:**
- **Tesla Model S/3**: Dashboard instrument cluster graphics
- **BMW iDrive systems**: Navigation and entertainment interface elements
- **Medical devices**: Patient monitors, diagnostic equipment displays
- **Industrial control panels**: HMI (Human Machine Interface) screens

**Development Hardware:**
- **Arduino TFT displays**: ST7735, ILI9341 display controllers
- **Raspberry Pi projects**: PiTFT displays and LED matrix panels
- **ESP32/ESP8266**: IoT project displays and web interfaces
- **STM32 microcontrollers**: Embedded system displays

**Why RGB565 Instead of Full RGB?**
- **Memory efficiency**: 16 bits vs 24 bits = 33% less memory usage
- **Speed**: Faster processing on limited hardware
- **Cost**: Cheaper displays and controllers
- **Battery life**: Less data to process = longer battery

**Real Examples You Use Every Day:**
- **Your Apple Watch**: When you check the time, swipe through apps - RGB565 saves battery life
- **Tesla dashboard**: The speedometer and navigation graphics use RGB565 for smooth performance
- **Your old Nintendo 3DS**: Game graphics and interface elements 
- **Smart thermostat at home**: The temperature display and touch interface
- **Fitbit on your wrist**: Activity tracking screens and notification displays
- **Arduino projects**: Every LCD shield and display module you've seen

**Why These Companies Choose RGB565:**
- **Apple**: Extends Apple Watch battery life by 15-20%
- **Tesla**: Enables smooth 60fps dashboard animations on automotive hardware
- **Nintendo**: Fits more game graphics in limited cartridge memory
- **Nest/Ecobee**: Reduces power consumption in always-on displays

**The Conversion You're Doing:**
- Normal RGB: 8+8+8 = 24 bits per pixel
- RGB565: 5+6+5 = 16 bits per pixel  
- You're learning the exact math that hardware engineers use daily!

### 4. **API Integration**
- **What:** Connecting to external services (text-to-speech API)
- **Why:** Leverage cloud services instead of building everything from scratch
- **How:** HTTP requests with authentication to generate audio files

### 5. **Bash Scripting**
- **What:** Command-line automation
- **Why:** Setup tasks and environment configuration should be automated
- **How:** `setup.sh` securely handles API key configuration

### 6. **Makefile Automation**
- **What:** Task automation and build management
- **Why:** Complex compilation and Docker commands simplified to `make run`
- **How:** Standardized commands for compile, build, run, and cleanup operations

---

## Learning Objectives

By completing this lab, you will understand how to:
- Set up development environments using Codespaces
- Containerize applications with Docker and docker-compose
- Perform efficient data transformations with bitwise operations in C
- Integrate external APIs into your applications using HTTP libraries
- Automate workflows with bash scripts and Makefiles
- Handle sensitive data (API keys) securely
- Compile and build C applications using modern toolchains

---

## Getting Started (80-Minute Lab)

### Phase 1: Environment Setup (10 minutes)
1. **Create Your Codespace:**
   - Click "Use this template" to create your own copy
   - Open in GitHub Codespace (green "Create codespace" button)
   - Wait for the devcontainer to initialize

2. **Secure API Setup:**
   ```bash
   ./setup.sh
   ```
   - Paste your text-to-speech API key when prompted
   - This creates a `.env` file that stays secure (not committed to Git)

### Phase 2: Docker Configuration (20 minutes)
Your task is to complete the containerization setup:

1. **Complete `docker-compose.yml`:** Add the environment file configuration
2. **Complete `Makefile`:** Write the `run` command to start the application

### Phase 3: Core Logic Implementation (30 minutes)
Complete the missing pieces in `main.c`:

1. **Bitwise RGB565 Conversion:**
   - Convert 8-bit RGB values to 5-6-5 bit format
   - Use bit shifting and masking operations in C

2. **API Integration:**
   - Take the calculated RGB565 value
   - Generate audio using HTTP requests to text-to-speech API

### Phase 4: Execution & Verification (20 minutes)
1. Run your completed application:
   ```bash
   make run
   ```

2. Verify your results:
   - Check that `output.wav` was created
   - Download and listen to the audio file
   - Push your completed code to GitHub

---

## 🎨 Example: How It All Works Together

**Input:** RGB(255, 128, 64) - A nice orange color

**Bitwise Conversion Process:**
```
Red:   255 >> 3 = 31  (5 bits) → 31 << 11 = 63488
Green: 128 >> 2 = 32  (6 bits) → 32 << 5  = 1024  
Blue:  64  >> 3 = 8   (5 bits) → 8        = 8
RGB565: 63488 | 1024 | 8 = 64520
```

**API Call:** "The RGB565 value is 64520"

**Result:** Docker container outputs `output.wav` with that text spoken aloud

---

## Project Architecture

```
color-to-voice-container/
├── .devcontainer/          # Codespaces configuration
│   └── devcontainer.json   # Defines our development environment
├── .env                    # API keys (auto-generated, git-ignored)
├── .gitignore             # What NOT to commit
├── Dockerfile             # How to build our app container  
├── docker-compose.yml     # Multi-container orchestration
├── Makefile              # Compilation and automation commands
├── setup.sh              # Environment setup script
├── main.c               # Your C application
├── src/                 # Source code directory
└── include/             # Header files
```

---

## Why This Architecture?

**Separation of Concerns:** Each technology handles what it does best
- **Codespaces:** Development environment consistency
- **Docker:** Runtime environment consistency  
- **Bash:** System-level automation
- **Make:** Build system and workflow automation
- **C:** Efficient application logic and system programming
- **APIs:** External service integration

**Real-World Relevance:** This is how professional software projects are structured
- Environment configuration is code (`.devcontainer/`)
- Secrets are managed securely (`.env` files)
- Complex build processes are automated (`Makefile`)
- Applications are containerized for deployment (`Docker`)

**Why C + Makefile?**
- **Performance:** C provides direct hardware access and efficient execution
- **Learning:** Understanding how build systems work is fundamental
- **Industry Standard:** Most system software uses C with Make-based build systems
- **Bitwise Operations:** C excels at low-level bit manipulation

---

## Success Criteria

Your project is complete when:
- Codespace opens without errors
- `make compile` builds the C application successfully
- `make run` executes successfully  
- `output.wav` file is generated
- Audio file contains the correct RGB565 value
- All code is committed and pushed to GitHub

---

## Stuck? Use Your Week 10 Strategy!

Remember the three-phase approach:
1. **Ask the AI:** Use GitHub's chat to understand requirements
2. **Code it yourself:** Apply the concepts you've learned
3. **Debug with AI:** Use the agent to help fix issues

---

*Good luck! You're about to see how all these technologies work together in real software development.*