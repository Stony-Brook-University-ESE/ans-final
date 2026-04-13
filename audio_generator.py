#!/usr/bin/env python3

import os
import sys
import json
import google.genai as genai
from gtts import gTTS
from moviepy import VideoFileClip, AudioFileClip, CompositeVideoClip

def check_requirements():
    """Check if all required files and environment variables are present"""
    
    # Check for Gemini API key
    api_key = os.getenv('GEMINI_API_KEY')
    if not api_key:
        print("ERROR: Gemini API key not found!")
        print("Please set your API key as an environment variable:")
        print("export GEMINI_API_KEY='your-api-key-here'")
        print("Or create a .env file with GEMINI_API_KEY=your-api-key-here")
        return False
    
    # Check for background video
    if not os.path.exists('background.mp4'):
        print("ERROR: background.mp4 not found!")
        print("Please add a background video file named 'background.mp4' to the project directory")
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
    
    # Simple color detection logic
    if r > 220 and g > 220 and b > 220:
        return "white"
    elif r < 40 and g < 40 and b < 40:
        return "black"
    elif r > 200 and g < 90 and b < 90:
        return "red" 
    elif g > 200 and r < 90 and b < 90:
        return "green"
    elif b > 200 and r < 90 and g < 90:
        return "blue"
    elif r > 200 and g > 200 and b < 90:
        return "yellow"
    elif r > 200 and b > 200 and g < 90:
        return "magenta"
    elif g > 200 and b > 200 and r < 90:
        return "cyan"
    elif r > 180 and g > 100 and g < 150 and b < 100:
        return "orange"
    elif r > 150 and g < 100 and b > 150:
        return "purple"
    elif r > 100 and g > 150 and b < 100:
        return "olive"
    elif r >= g and r >= b:
        return "red-toned"
    elif g >= r and g >= b:
        return "green-toned"
    else:
        return "blue-toned"

def generate_script(color_data):
    """Generate a motivational script using Google Gemini API"""
    
    print("Generating motivational script with Gemini 2.5 Flash Lite...")
    
    # Configure Gemini API with new client
    api_key = os.getenv('GEMINI_API_KEY')
    client = genai.Client(api_key=api_key)
    
    # Extract data
    rgb = color_data['rgb888']
    rgb565 = color_data['rgb565']
    color_name = infer_color_name(rgb)
    
    # Create a motivational prompt about colors and technology
    prompt = f"""Write a motivational and inspiring script about the power of technology and color conversion. 
    
    Include these exact technical details:
    - RGB888 color ({rgb['red']}, {rgb['green']}, {rgb['blue']}) which appears as {color_name}
    - Converts to RGB565 value {rgb565} (hexadecimal 0x{rgb565:04X})
    - This conversion is used in embedded systems and displays
    
    The script should be:
    - 30-60 seconds long when spoken
    - Uplifting and positive about technology and learning
    - Educational about how colors work in digital systems
    - Suitable for a general audience
    - Include the technical information naturally within the motivational content
    
    Please write only the script text, no additional formatting or instructions."""
    
    try:
        # Use the new API to generate content with Gemini 2.5 Flash Lite
        response = client.models.generate_content(
            model="gemini-2.0-flash-exp",  # Updated to latest model
            contents=prompt
        )
        script = response.text.strip()
        
        # Save script to file
        with open('script.txt', 'w', encoding='utf-8') as f:
            f.write(script)
        
        print(f"Script saved to 'script.txt'")
        print(f"Preview: {script[:100]}...")
        return script
        
    except Exception as e:
        print(f"Error generating script: {e}")
        return None

def generate_voiceover(script):
    """Generate voiceover audio from script using Google Text-to-Speech (Free)"""
    
    print("Generating voiceover...")
    
    try:
        # Create TTS object with English language
        # You can change the language code: 'en' (English), 'es' (Spanish), 'fr' (French), etc.
        tts = gTTS(text=script, lang='en', slow=False)
        
        # Save audio to file
        tts.save("voiceover.mp3")
        print("Voiceover saved to 'voiceover.mp3'")
        return True
        
    except Exception as e:
        print(f"Error generating voiceover: {e}")
        return False

def create_final_video():
    """Combine background video with voiceover to create final video"""
    
    print("Creating final video...")
    
    try:
        # Load the background video
        video = VideoFileClip("background.mp4")
        
        # Load the voiceover audio
        audio = AudioFileClip("voiceover.mp3")
        
        # Get the duration of the audio
        audio_duration = audio.duration
        
        # If video is longer than audio, trim the video
        if video.duration > audio_duration:
            video = video.with_duration(audio_duration)
        # If audio is longer than video, loop the video
        elif audio_duration > video.duration:
            # Calculate how many times to loop the video
            loops_needed = int(audio_duration / video.duration) + 1
            video_clips = [video] * loops_needed
            video = CompositeVideoClip(video_clips).with_duration(audio_duration)
        
        # Set the audio of the video to our voiceover
        final_video = video.with_audio(audio)
        
        # Write the final video file
        final_video.write_videofile(
            "final_video.mp4",
            codec='libx264',
            audio_codec='aac',
            temp_audiofile='temp-audio.m4a',
            remove_temp=True
        )
        
        print("Final video saved to 'final_video.mp4'")
        
        # Clean up
        video.close()
        audio.close()
        final_video.close()
        
        return True
        
    except Exception as e:
        print(f"Error creating final video: {e}")
        return False

def create_color_visualization(color_data, output_file="color_info.txt"):
    """Create a text file with color information for reference"""
    
    rgb = color_data['rgb888']
    rgb565 = color_data['rgb565']
    color_name = infer_color_name(rgb)
    
    info = f"""Color Conversion Information
=============================

Original RGB888: ({rgb['red']}, {rgb['green']}, {rgb['blue']})
Color appears as: {color_name}
RGB565 value: {rgb565} (0x{rgb565:04X})

Conversion process:
- Red: {rgb['red']} >> 3 = {rgb['red'] >> 3} (5 bits)
- Green: {rgb['green']} >> 2 = {rgb['green'] >> 2} (6 bits)  
- Blue: {rgb['blue']} >> 3 = {rgb['blue'] >> 3} (5 bits)

RGB565 format packs color into 16 bits:
- Bits 15-11: Red (5 bits)
- Bits 10-5:  Green (6 bits)
- Bits 4-0:   Blue (5 bits)

This format is used in:
- Embedded displays
- Mobile devices  
- IoT systems
- Game consoles
"""
    
    with open(output_file, 'w') as f:
        f.write(info)
    
    print(f"Color information saved to {output_file}")

def main():
    """Main function to run the motivational video generator"""
    
    print("=== Color-to-Voice Video Generator ===")
    print("Reading data from C program...")
    print()
    
    # Check requirements
    if not check_requirements():
        sys.exit(1)
    
    # Load color data from C program
    color_data = load_color_data()
    if not color_data:
        print("Failed to load color data. Exiting.")
        sys.exit(1)
    
    rgb = color_data['rgb888']
    rgb565 = color_data['rgb565']
    color_name = infer_color_name(rgb)
    
    print(f"Processing color: RGB888({rgb['red']}, {rgb['green']}, {rgb['blue']}) -> RGB565({rgb565}) -> {color_name}")
    print("-" * 60)
    
    # Step 1: Generate script using Gemini
    script = generate_script(color_data)
    if not script:
        print("Failed to generate script. Exiting.")
        sys.exit(1)
    
    # Step 2: Generate voiceover
    if not generate_voiceover(script):
        print("Failed to generate voiceover. Exiting.")
        sys.exit(1)
    
    # Step 3: Create final video
    if not create_final_video():
        print("Failed to create final video. Exiting.")
        sys.exit(1)
    
    # Step 4: Create color visualization info
    create_color_visualization(color_data)
    
    print("\n" + "=" * 60)
    print("SUCCESS! Video generation complete.")
    print("Files created:")
    print("- script.txt (generated motivational script)")
    print("- voiceover.mp3 (generated audio)")
    print("- final_video.mp4 (final video with background)")
    print("- color_info.txt (color conversion details)")
    print("=" * 60)
    print("\nTo view the result:")
    print("1. Download final_video.mp4 from the file browser")
    print("2. Or play locally if you have video player installed")

if __name__ == "__main__":
    main()