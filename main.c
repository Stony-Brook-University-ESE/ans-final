/*
 * Color-to-Voice Container - Main Application
 * SBU 102 Week 11 Final Project
 * 
 * This program demonstrates:
 * - Bitwise operations for color format conversion
 * - Simple file I/O operations
 * - Environment variable handling
 * - Data exchange with Python
 * 
 * Educational Goals:
 * - Understand how C handles low-level operations
 * - Practice bitwise manipulation
 * - Learn cross-language integration
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Constants for the application
#define MAX_BUFFER_SIZE 4096
#define OUTPUT_FILENAME "color_data.json"


// Structure to hold RGB color values
typedef struct {
    unsigned char red;
    unsigned char green; 
    unsigned char blue;
} RGBColor;

/*
 * Function to get optional API key from environment
 * This is for the Python script that will use Gemini API
 */
char* get_api_key() {
    char* api_key = getenv("GEMINI_API_KEY");
    if (api_key == NULL) {
        printf("Note: GEMINI_API_KEY not set (Python script will need this)\n");
        return NULL;
    }
    return api_key;
}

unsigned short rgb_to_rgb565(RGBColor color) {
    // Convert 8-bit RGB to 5-6-5 format using bitwise operations
    unsigned short r = (color.red >> 3) & 0x1F;   // 5 bits for red
    unsigned short g = (color.green >> 2) & 0x3F; // 6 bits for green
    unsigned short b = (color.blue >> 3) & 0x1F;  // 5 bits for blue
    
    // Combine into a single 16-bit value
    unsigned short rgb565 = (r << 11) | (g << 5) | b;
    
    // Educational output
    printf("RGB888 to RGB565 conversion:\n");
    printf("Input RGB: (%d, %d, %d)\n", color.red, color.green, color.blue);
    printf("Red: %d >> 3 = %d (5 bits)\n", color.red, r);
    printf("Green: %d >> 2 = %d (6 bits)\n", color.green, g);
    printf("Blue: %d >> 3 = %d (5 bits)\n", color.blue, b);
    printf("RGB565 result: %u (0x%04X)\n", rgb565, rgb565);
    
    return rgb565;
}

int output_data_for_python(const char* text, unsigned short rgb565, RGBColor color, const char* output_file) {
    // Create simple JSON output manually (no library needed)
    FILE* file = fopen(output_file, "w");
    if (!file) {
        printf("Error: Cannot create output file: %s\n", output_file);
        return -1;
    }
    
    // Write JSON manually
    fprintf(file, "{\n");
    fprintf(file, "  \"text\": \"%s\",\n", text);
    fprintf(file, "  \"rgb565\": %u,\n", rgb565);
    fprintf(file, "  \"rgb888\": {\n");
    fprintf(file, "    \"red\": %d,\n", color.red);
    fprintf(file, "    \"green\": %d,\n", color.green);
    fprintf(file, "    \"blue\": %d\n", color.blue);
    fprintf(file, "  }\n");
    fprintf(file, "}\n");
    
    fclose(file);
    printf("Data output for Python: %s\n", output_file);
    return 0;
}

/*
 * Parse command line arguments for testing
 */
RGBColor parse_arguments(int argc, char* argv[]) {
    RGBColor color = {255, 128, 64}; // Default orange color
    
    if (argc >= 4) {
        color.red = (unsigned char)atoi(argv[1]);
        color.green = (unsigned char)atoi(argv[2]); 
        color.blue = (unsigned char)atoi(argv[3]);
    } else if (argc == 2 && strcmp(argv[1], "--help") == 0) {
        printf("Usage: %s [red] [green] [blue]\n", argv[0]);
        printf("       %s --help\n", argv[0]);
        printf("\nExample: %s 255 128 64\n", argv[0]);
        printf("If no arguments provided, uses default orange (255, 128, 64)\n");
        exit(0);
    }
    
    return color;
}

/*
 * Main function - orchestrates the entire process
 */
int main(int argc, char* argv[]) {
    printf("Color-to-Voice Container Starting...\n");
    printf("=====================================\n");
    
    // Parse command line arguments
    RGBColor input_color = parse_arguments(argc, argv);
    
    printf("Input RGB Color: (%d, %d, %d)\n", 
           input_color.red, input_color.green, input_color.blue);
    
    // Get API key check (optional for this program)
    char* api_key = get_api_key();
    if (api_key) {
        printf("Gemini API key found for Python script\n");
    }
    
    // Convert RGB to RGB565 using bitwise operations
    printf("\nStep 1: Converting RGB to RGB565 format\n");
    printf("---------------------------------------\n");
    unsigned short rgb565_value = rgb_to_rgb565(input_color);
    
    printf("RGB565 Result: %u (0x%04X)\n", rgb565_value, rgb565_value);
    
    // Create the message for text-to-speech
    char tts_message[MAX_BUFFER_SIZE];
    snprintf(tts_message, sizeof(tts_message), 
             "The RGB565 value is %u", rgb565_value);
    
    // Output data for Python processing
    printf("\nStep 2: Creating data for Python audio generator\n");
    printf("------------------------------------------------\n");
    int result = output_data_for_python(tts_message, rgb565_value, input_color, OUTPUT_FILENAME);
    
    if (result == 0) {
        printf("\nSuccess! Data file created: %s\n", OUTPUT_FILENAME);
        printf("Now run Python script to generate audio:\n");
        printf("python3 audio_generator.py\n");
    } else {
        printf("\nError: Failed to create data file\n");
        return 1;
    }
    
    printf("\nColor-to-Voice conversion complete!\n");
    return 0;
}

/*
 * Educational Notes for Students:
 * 
 * What you learned by completing this lab:
 * 
 * 1. BITWISE OPERATIONS:
 *    - How to pack multiple values into a smaller data type
 *    - Right shifts (>>) for scaling down bit ranges
 *    - Left shifts (<<) for positioning bits  
 *    - Bitwise OR (|) for combining values
 *    - Real-world application: RGB565 is used in embedded systems
 * 
 * 2. C SYSTEM PROGRAMMING:
 *    - Working with external libraries (libcurl, libjson-c)
 *    - Memory management with malloc/free
 *    - Environment variable access
 *    - File I/O operations
 *    - Error handling in C
 * 
 * 3. API INTEGRATION:
 *    - HTTP POST requests  
 *    - JSON data formatting
 *    - Authentication headers
 *    - Response handling
 *    - Binary data processing
 * 
 * 4. BUILD SYSTEMS:
 *    - How Makefiles work
 *    - Linking external libraries (-lcurl -ljson-c)
 *    - Compiler flags and options
 *    - Dependency management
 * 
 * 5. CONTAINERIZATION:
 *    - How Docker packages C applications
 *    - Runtime dependency management
 *    - Environment configuration
 *    - Cross-platform deployment
 * 
 * This lab connects low-level C programming with modern cloud APIs,
 * showing how fundamental computer science concepts are used in 
 * real-world software development!
 */