"""Recognize the expected screen at the smoke test's fixed 960 x 540 resolution."""
import sys
from PIL import Image


def visible(image, screen):
    if image.size != (960, 540):
        return False
    if screen == "menu":
        r, g, b = image.getpixel((350, 270))
        return max(abs(r - 241), abs(g - 189), abs(b - 114)) < 18

    # Each paper manifest occupies most of this slice, including at the ends
    # of the three-crate carousel. The physics lab has no manifests.
    for x in (173, 480, 806):
        region = image.crop((x - 55, 418, x + 55, 461))
        pixels = [region.getpixel((x, y)) for y in range(0, region.height, 3) for x in range(0, region.width, 3)]
        if sum(r > 170 and r > g > b and r - b > 18 for r, g, b in pixels) < len(pixels) * .4:
            return False
    return True


if __name__ == "__main__":
    with Image.open(sys.argv[2]) as screenshot:
        sys.exit(0 if visible(screenshot.convert("RGB"), sys.argv[1]) else 1)
