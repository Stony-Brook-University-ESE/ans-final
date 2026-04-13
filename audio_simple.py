#!/usr/bin/env python3

import os
import sys
import json
import google.genai as genai
from gtts import gTTS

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

def derive_the_color_name_using_ai(color_data):
    # call api to find out the color name
    return f"The color is {infer_color_name(color_data['rgb888'])} (RGB: {color_data['rgb888']}, RGB565: {color_data['rgb565']}). This color can evoke feelings of warmth and energy. Embrace the vibrant energy of this color and let it inspire you to take bold actions today!"

def generate_voiceover(script):
    """Generate voiceover audio from script"""
    
    print("Generating voiceover...")
    
    try:
        tts = gTTS(text=script, lang='en', slow=False)
        tts.save("voiceover.mp3")
        print("Voiceover saved to 'voiceover.mp3'")
        return True
        
    except Exception as e:
        print(f"Error generating voiceover: {e}")
        return False

def main():
    """Main function - audio only version"""
    
    print("=== Color-to-Voice Audio Generator (Simple) ===")
    print()
    
    if not check_requirements():
        sys.exit(1)
    
    color_data = load_color_data()
    if not color_data:
        print("Failed to load color data. Exiting.")
        sys.exit(1)
    
    rgb = color_data['rgb888'] 
    rgb565 = color_data['rgb565']
    print(f"Processing: RGB({rgb['red']}, {rgb['green']}, {rgb['blue']}) -> RGB565({rgb565})")
    print("-" * 50)
    
    # Generate script
    # to do for students:
    # parsing the json file
    script = f"RGB888 to RGB565 conversion: {rgb} to {rgb565}"
    color_name = derive_the_color_name_using_ai(color_data   )
    script += f"\n\n{color_name}"
    # Generate audio
    if not generate_voiceover(script):
        print("Failed to generate voiceover. Exiting.")
        sys.exit(1)
    
    print("\nSUCCESS! Files created:")
    print("- script.txt (motivational script)")
    print("- voiceover.mp3 (audio file)")
    print("\nDownload voiceover.mp3 to listen!")

if __name__ == "__main__":
    main()