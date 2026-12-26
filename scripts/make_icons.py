"""Draws every app icon from one shape: two neighbouring houses. Needs Pillow."""

import re
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
GREEN = (15, 107, 76, 255)
WHITE = (255, 255, 255, 255)
MINT = (143, 213, 181, 255)
BIG = 2048


def house(draw, left, right, roof, eaves, floor, color):
    middle = (left + right) / 2
    draw.polygon([(left, eaves), (middle, roof), (right, eaves)], fill=color)
    draw.line([(left, eaves), (middle, roof), (right, eaves)], fill=color, width=60, joint="curve")
    for x in (left, middle, right):
        y = roof if x == middle else eaves
        draw.ellipse([x - 30, y - 30, x + 30, y + 30], fill=color)
    draw.rounded_rectangle([left + 40, eaves - 20, right - 40, floor], 40, fill=color)


def houses(share, background=None):
    """The two houses, `share` of the canvas wide."""
    art = Image.new("RGBA", (BIG, BIG), (0, 0, 0, 0))
    draw = ImageDraw.Draw(art)
    house(draw, 1215, 1870, 800, 1100, 1640, MINT)
    # A gap in the shape of the front house keeps the two apart.
    gap = Image.new("L", art.size, 255)
    house(ImageDraw.Draw(gap), 120, 1220, 330, 850, 1700, 0)
    art.putalpha(Image.composite(art.getchannel("A"), gap, gap))
    draw = ImageDraw.Draw(art)
    house(draw, 178, 1162, 408, 870, 1640, WHITE)
    draw.rounded_rectangle([560, 1130, 780, 1700], 110, fill=(0, 0, 0, 0))
    draw.rectangle([530, 1560, 559, 1660], fill=WHITE)
    draw.rectangle([781, 1560, 810, 1660], fill=WHITE)
    draw.rectangle([500, 1641, 840, 1710], fill=(0, 0, 0, 0))
    art = art.crop(art.getbbox())
    width = int(BIG * share)
    art = art.resize((width, art.height * width // art.width), Image.LANCZOS)
    canvas = Image.new("RGBA", (BIG, BIG), background or (0, 0, 0, 0))
    canvas.alpha_composite(art, ((BIG - art.width) // 2, (BIG - art.height) // 2))
    return canvas


def rounded(image):
    mask = Image.new("L", image.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, BIG - 1, BIG - 1], BIG // 5, fill=255)
    image.putalpha(mask)
    return image


def save(image, path, size, opaque=False):
    target = ROOT / path
    target.parent.mkdir(parents=True, exist_ok=True)
    small = image.resize((size, size), Image.LANCZOS)
    (small.convert("RGB") if opaque else small).save(target, optimize=True)


square = houses(0.66, GREEN)
tile = rounded(houses(0.70, GREEN))
foreground = houses(0.46)

for density, scale in {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}.items():
    folder = f"android/app/src/main/res/mipmap-{density}"
    save(tile, f"{folder}/ic_launcher.png", int(48 * scale))
    save(foreground, f"{folder}/ic_launcher_foreground.png", int(108 * scale))

ios = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
for old in (ROOT / ios).glob("*.png"):
    points, scale = re.search(r"-([\d.]+)x[\d.]+@(\d)x", old.name).groups()
    save(square, f"{ios}/{old.name}", round(float(points) * int(scale)), opaque=True)

for size in (192, 512):
    save(tile, f"web/icons/Icon-{size}.png", size)
    save(houses(0.56, GREEN), f"web/icons/Icon-maskable-{size}.png", size, opaque=True)
save(tile, "web/favicon.png", 32)
save(square, "store/icon-512.png", 512, opaque=True)
