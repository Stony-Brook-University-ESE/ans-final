#!/usr/bin/env python3

import os
import sys
import json
import google.genai as genai

def check_requirements():
    """Check if all required files and environment variables are present"""
    
    # Check for Gemini API key
    api_key = os.getenv('GEMINI_API_KEY')
    if not api_key:
        print("ERROR: Gemini API key not found!")
        print("Please set your API key as an environment variable:")
        print("export GEMINI_API_KEY='your-api-key-here'")
        return False
    
    # Check for input data file from C program
    if not os.path.exists('color_data.json'):
        print("ERROR: color_data.json not found!")
        print("Please run the C program first to generate the input data:")
        print("./main [red] [green] [blue]")
        return False
    
    return True

def load_color_data():
    """Load RGB and color data from the C program output"""
    
    print("Loading color data from C program...")
    
    try:
        with open('color_data.json', 'r') as f:
            data = json.load(f)
        
        print(f"Loaded data: {data}")
        return data
        
    except Exception as e:
        print(f"Error loading color data: {e}")
        return None

def infer_color_name(rgb):
    """Infer a color name from RGB values"""
    
    r, g, b = rgb['red'], rgb['green'], rgb['blue']
    
    if r > 220 and g > 220 and b > 220: return "white"
    elif r < 40 and g < 40 and b < 40: return "black"
    elif r > 200 and g < 90 and b < 90: return "red" 
    elif g > 200 and r < 90 and b < 90: return "green"
    elif b > 200 and r < 90 and g < 90: return "blue"
    elif r > 200 and g > 200 and b < 90: return "yellow"
    elif r > 200 and b > 200 and g < 90: return "magenta"
    elif r > 180 and g > 100 and b < 100: return "orange"
    else: return "mixed color"

def generate_script(color_data):
    """Generate a motivational script using Google Gemini API"""
    
    print("Generating motivational script with Gemini...")
    
    api_key = os.getenv('GEMINI_API_KEY')
    client = genai.Client(api_key=api_key)
    
    rgb = color_data['rgb888']
    rgb565 = color_data['rgb565']
    color_name = infer_color_name(rgb)
    
    prompt = f"""Write a motivational script about technology and color conversion:
    
    - RGB888 color ({rgb['red']}, {rgb['green']}, {rgb['blue']}) appears as {color_name}  
    - Converts to RGB565 value {rgb565} (hex 0x{rgb565:04X})
    - Used in embedded systems and displays
    
    Make it inspiring, 30-60 seconds when spoken."""
    
    try:
        response = client.models.generate_content(
            model="gemini-2.0-flash-exp",
            contents=prompt
        )
        script = response.text.strip()
        
        with open('script.txt', 'w', encoding='utf-8') as f:
            f.write(script)
        
        print("Script saved to 'script.txt'")
        print("\nGenerated Script:")
        print("-" * 50)
        print(script)
        print("-" * 50)
        return script
        
    except Exception as e:
        print(f"Error generating script: {e}")
        return None

def main():
    """Main function - script generation only"""
    
    print("=== Color-to-Script Generator (Text Only) ===")
    print()
    
    if not check_requirements():
        sys.exit(1)
    
    color_data = load_color_data()
    if not color_data:
        print("Failed to load color data. Exiting.")
        sys.exit(1)
    
    rgb = color_data['rgb888'] 
    rgb565 = color_data['rgb565']
    color_name = infer_color_name(rgb)
    print(f"Processing: RGB({rgb['red']}, {rgb['green']}, {rgb['blue']}) -> RGB565({rgb565}) -> {color_name}")
    print("-" * 50)
    
    # Generate script
    script = generate_script(color_data)
    if not script:
        print("Failed to generate script. Exiting.")
        sys.exit(1)
    
    print("\nSUCCESS! Files created:")
    print("- script.txt (motivational script)")
    print("\nNote: For audio generation, install gtts and use audio_simple.py")
    print("Command: pip3 install --break-system-packages gtts")

if __name__ == "__main__":
    main()