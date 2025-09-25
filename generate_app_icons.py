#!/usr/bin/env python3
from PIL import Image
import os
import sys

def generate_icons():
    source_image = "assets/images/main_icon.png"

    if not os.path.exists(source_image):
        print(f"Error: {source_image} not found!")
        sys.exit(1)

    img = Image.open(source_image)

    if img.mode != 'RGBA':
        img = img.convert('RGBA')

    # Android icons
    android_sizes = {
        'mipmap-mdpi': 48,
        'mipmap-hdpi': 72,
        'mipmap-xhdpi': 96,
        'mipmap-xxhdpi': 144,
        'mipmap-xxxhdpi': 192
    }

    print("Generating Android icons...")
    for folder, size in android_sizes.items():
        output_dir = f"android/app/src/main/res/{folder}"
        os.makedirs(output_dir, exist_ok=True)
        output_path = f"{output_dir}/ic_launcher.png"
        resized = img.resize((size, size), Image.Resampling.LANCZOS)
        resized.save(output_path, "PNG")
        print(f"  Created {output_path} ({size}x{size})")

    # iOS icons
    ios_sizes = [
        (20, 1), (20, 2), (20, 3),
        (29, 1), (29, 2), (29, 3),
        (40, 1), (40, 2), (40, 3),
        (50, 1), (50, 2),
        (57, 1), (57, 2),
        (60, 2), (60, 3),
        (72, 1), (72, 2),
        (76, 1), (76, 2),
        (83.5, 2),
        (1024, 1)
    ]

    print("\nGenerating iOS icons...")
    output_dir = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    os.makedirs(output_dir, exist_ok=True)

    for base_size, scale in ios_sizes:
        actual_size = int(base_size * scale)
        if base_size == 83.5:
            filename = f"Icon-App-83.5x83.5@{scale}x.png"
        else:
            size_str = int(base_size)
            filename = f"Icon-App-{size_str}x{size_str}@{scale}x.png"

        output_path = f"{output_dir}/{filename}"
        resized = img.resize((actual_size, actual_size), Image.Resampling.LANCZOS)
        resized.save(output_path, "PNG")
        print(f"  Created {filename} ({actual_size}x{actual_size})")

    print("\nAll icons generated successfully!")

if __name__ == "__main__":
    generate_icons()