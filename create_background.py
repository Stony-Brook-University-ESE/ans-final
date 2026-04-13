#!/usr/bin/env python3

"""
Simple background video creator for the Color-to-Voice project.
Creates a solid color background video if background.mp4 is missing.
"""

import cv2
import numpy as np
import sys
import json

def create_color_background_video(color_data_file="color_data.json", output_file="background.mp4"):
    """Create a background video based on the RGB color from the C program"""
    
    print("Creating background video based on color data...")
    
    # Default color (orange) if no data file exists
    bg_color = (255, 128, 64)  # RGB format
    
    # Try to load color from the C program output
    try:
        with open(color_data_file, 'r') as f:
            data = json.load(f)
        rgb = data['rgb888']
        bg_color = (rgb['blue'], rgb['green'], rgb['red'])  # OpenCV uses BGR
        print(f"Using color from C program: RGB({rgb['red']}, {rgb['green']}, {rgb['blue']})")
    except:
        print(f"Could not load {color_data_file}, using default orange color")
        bg_color = (64, 128, 255)  # BGR format for default orange
    
    # Video parameters
    width = 1280
    height = 720
    fps = 30
    duration = 60  # 60 seconds should be enough for most scripts
    
    # Create video writer
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_file, fourcc, fps, (width, height))
    
    # Create a single frame with the color
    frame = np.full((height, width, 3), bg_color, dtype=np.uint8)
    
    # Add some visual interest - subtle gradient
    for y in range(height):
        brightness = int(20 * np.sin(y * np.pi / height))
        frame[y, :] = np.clip(frame[y, :] + brightness, 0, 255)
    
    # Write frames
    total_frames = fps * duration
    for i in range(total_frames):
        out.write(frame)
        if i % (fps * 5) == 0:  # Print progress every 5 seconds
            print(f"Progress: {i//fps}/{duration} seconds")
    
    # Release everything
    out.release()
    print(f"Background video created: {output_file}")
    print(f"Duration: {duration} seconds, Resolution: {width}x{height}")

def create_simple_background(output_file="background.mp4"):
    """Create a simple gradient background if no color data is available"""
    
    print("Creating simple gradient background...")
    
    # Video parameters
    width = 1280
    height = 720
    fps = 30  
    duration = 60
    
    # Create video writer
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_file, fourcc, fps, (width, height))
    
    # Create animated gradient background
    total_frames = fps * duration
    for i in range(total_frames):
        # Create a frame with animated colors
        frame = np.zeros((height, width, 3), dtype=np.uint8)
        
        # Animated color shift
        time_factor = i / total_frames
        base_r = int(128 + 127 * np.sin(2 * np.pi * time_factor))
        base_g = int(128 + 127 * np.sin(2 * np.pi * time_factor + 2))
        base_b = int(128 + 127 * np.sin(2 * np.pi * time_factor + 4))
        
        # Create gradient
        for y in range(height):
            for x in range(width):
                r = int(base_r * (1 - y/height))
                g = int(base_g * (1 - x/width)) 
                b = int(base_b * (y/height))
                frame[y, x] = [b, g, r]  # BGR format
        
        out.write(frame)
        
        if i % (fps * 5) == 0:
            print(f"Progress: {i//fps}/{duration} seconds")
    
    out.release()
    print(f"Animated background created: {output_file}")

if __name__ == "__main__":
    import argparse
    
    parser = argparse.ArgumentParser(description="Create background video for Color-to-Voice project")
    parser.add_argument("--simple", action="store_true", help="Create simple animated background")
    parser.add_argument("--output", default="background.mp4", help="Output filename")
    
    args = parser.parse_args()
    
    try:
        import cv2
        import numpy as np
        
        if args.simple:
            create_simple_background(args.output)
        else:
            create_color_background_video(output_file=args.output)
            
    except ImportError:
        print("ERROR: OpenCV (cv2) and numpy are required for background video creation.")
        print("Install with: pip3 install --break-system-packages opencv-python numpy")
        print("")
        print("Alternative: Add your own background.mp4 file manually.")
        sys.exit(1)