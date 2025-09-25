from PIL import Image, ImageDraw
import math

# Create a 1024x1024 image with a gradient background
img = Image.new('RGB', (1024, 1024), color='#1a0033')
draw = ImageDraw.Draw(img)

# Create gradient background (purple to pink)
for y in range(1024):
    # Gradient from dark purple at top to pink/orange at bottom
    ratio = y / 1024
    r = int(26 + (255 - 26) * ratio)  # From dark to bright
    g = int(0 + (100 - 0) * ratio)     # Add some green
    b = int(51 + (150 - 51) * (1 - ratio))  # Purple to pink
    draw.rectangle([0, y, 1024, y+1], fill=(r, g, b))

# Draw the sun
sun_center = (512, 400)
sun_radius = 180

# Create sun with gradient
for i in range(sun_radius, 0, -1):
    # Gradient from yellow center to orange edge
    ratio = i / sun_radius
    r = 255
    g = int(255 * ratio + 150 * (1 - ratio))
    b = int(100 * (1 - ratio))
    draw.ellipse([sun_center[0]-i, sun_center[1]-i,
                  sun_center[0]+i, sun_center[1]+i], fill=(r, g, b))

# Draw horizontal lines through sun (retro effect)
line_spacing = 25
for i in range(5):
    y = sun_center[1] - 60 + (i * line_spacing)
    # Calculate line width within circle
    if abs(y - sun_center[1]) < sun_radius:
        x_offset = math.sqrt(sun_radius**2 - (y - sun_center[1])**2)
        draw.rectangle([sun_center[0] - x_offset, y - 2,
                       sun_center[0] + x_offset, y + 2], fill=(139, 0, 139))

# Draw mountains silhouette
mountains = [
    [(0, 600), (200, 450), (350, 550), (500, 400), (650, 500), (800, 450), (1024, 600), (1024, 1024), (0, 1024)],
    [(0, 700), (150, 600), (300, 650), (450, 580), (600, 620), (750, 570), (900, 630), (1024, 700), (1024, 1024), (0, 1024)]
]

# Draw background mountains (lighter)
draw.polygon(mountains[0], fill=(75, 0, 130))

# Draw foreground mountains (darker)
draw.polygon(mountains[1], fill=(25, 0, 51))

# Add some stars
import random
random.seed(42)
for _ in range(50):
    x = random.randint(0, 1024)
    y = random.randint(0, 350)
    size = random.randint(1, 3)
    draw.ellipse([x-size, y-size, x+size, y+size], fill=(255, 255, 255))

# Add water reflection effect at bottom
water_start = 700
for y in range(water_start, 1024):
    ratio = (y - water_start) / (1024 - water_start)
    for x in range(1024):
        if random.random() < 0.3:  # Add shimmer effect
            current = img.getpixel((x, y))
            brightened = tuple(min(255, int(c * (1 + 0.3 * ratio))) for c in current)
            draw.point((x, y), fill=brightened)

# Save the image
img.save('/Users/erasyl/Desktop/projects/casting-app/assets/images/app_icon.png')
print("Retro sunset icon created successfully!")