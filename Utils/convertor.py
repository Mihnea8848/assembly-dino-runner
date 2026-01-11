# I do NOT take credit for this code.
# Gemini wrote this :))

import sys
import os
from PIL import Image

def main():
    print("--- 8086 Sprite Converter ---")
    
    # 1. Get User Input
    image_path = input("Enter image filename (e.g. dino.png): ").strip()
    
    if not os.path.exists(image_path):
        print(f"Error: File '{image_path}' not found.")
        return

    label_name = input("Enter assembly label name (e.g. dino_sprite): ").strip()
    if not label_name:
        label_name = "sprite_data"

    # 2. Process Image
    try:
        # Convert to 256 colors (Palette mode)
        img = Image.open(image_path).convert('P', palette=Image.ADAPTIVE, colors=256)
        width, height = img.size
        data = list(img.getdata())
        
        # Output filename
        output_file = f"{label_name}.asm"
        
        print(f"Processing {width}x{height} image...")
        print(f"Writing to {output_file}...")

        with open(output_file, "w") as f:
            f.write(f"; --- Generated from {image_path} ---\n")
            f.write(f"{label_name}_w dw {width}\n")
            f.write(f"{label_name}_h dw {height}\n")
            f.write(f"{label_name} label byte\n")
            
            line_buffer = []
            
            for i, pixel in enumerate(data):
                # OPTIONAL: Convert specific colors
                # Example: If pixel is pure white (255), make it 0 (transparent)
                # if pixel == 255: pixel = 0
                
                line_buffer.append(str(pixel))
                
                # Write a chunk every 20 pixels (prevents lines from getting too long)
                if len(line_buffer) >= 20:
                    f.write(f"    db {','.join(line_buffer)}\n")
                    line_buffer = []
            
            # Flush remaining pixels
            if line_buffer:
                f.write(f"    db {','.join(line_buffer)}\n")
        
        print("Success! File created.")

    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    main()