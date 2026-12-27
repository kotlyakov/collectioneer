"""Recognize the expected screen at the smoke test's fixed 960 x 540 resolution."""
import sys
from itertools import groupby
from PIL import Image


def visible(image, screen, centers=()):
    if screen == "pin_closeup":
        return pin_closeup(image)
    if screen == "cutout_labels":
        if not three_cutout_labels(image):
            return False
        if not centers:
            return True
        left, right = cutout_label_spans(image)[centers[0]]
        return abs((left + right) / 2 - image.width / 2) <= image.width * 0.075
    if screen == "cutout_tutorial":
        return visible(image, "tutorial") and three_cutout_labels(image)

    if screen in ("wide_room", "wide_inspect"):
        if image.size != (1170, 540):
            return False
        for x in (8, 1161):
            if max(image.getpixel((x, 270))) < 20:
                return False
        labels = labels_visible(image, (228, 613, 999))
        if screen == "wide_inspect":
            return not labels and image.crop((140, 180, 1030, 445)).getcolors(64) is None
        return labels

    if screen in ("menu", "settings", "loading", "licenses"):
        width, height = image.size
        scale = min(width / 960, height / 540)
        probes = [(round(width / 2 + x * scale), round(height / 2 + y * scale))
                  for x in (-205, 205) for y in (-140, 140)]
        background = {"menu": (38, 56, 60), "settings": (48, 70, 73), "loading": (52, 65, 72), "licenses": (54, 69, 77)}[screen]
        panel = all(max(abs(a - b) for a, b in zip(image.getpixel(point), background)) <= 4 for point in probes)
        if screen != "loading" or not panel:
            return panel
        title = image.crop((round(width / 2 - 180 * scale), round(height / 2 - 122 * scale),
                            round(width / 2 + 180 * scale), round(height / 2 - 76 * scale)))
        return sum(r > 220 and g > 200 and b > 155 for r, g, b in title.getdata()) > 120 * scale * scale

    if screen in ("tutorial", "tutorial_dismissed"):
        width, height = image.size
        scale = min(width / 960, height / 540)
        probes = [(round(width / 2 + x * scale), round(y * scale))
                  for x in (-220, 220) for y in (94, 160)]
        panel = all(max(abs(a - b) for a, b in zip(image.getpixel(point), (48, 70, 73))) <= 4 for point in probes)
        return panel if screen == "tutorial" else not panel
    if screen == "rejection":
        width, height = image.size
        scaled_width = round(width * 540 / height)
        if scaled_width < 960:
            return False
        if image.size != (960, 540):
            left = (scaled_width - 960) // 2
            image = image.resize((scaled_width, 540)).crop((left, 0, left + 960, 540))
        # The toast at the top is outside this band. Allow for the rejection
        # panel's scale and alpha animation while requiring its long outline.
        for y in range(199, 240):
            outline = [image.getpixel((x, y)) for x in range(300, 660, 3)]
            gold = sum(r > 135 and 18 < r - g < 80 and 28 < g - b < 100 for r, g, b in outline)
            if gold >= len(outline) * 0.65:
                return True
        return False

    if image.size != (960, 540):
        return False
    if screen in ("release_room", "release_inspect"):
        buttons = ((16, 16, 120, 63), (146, 16, 264, 63),
                   (740, 16, 860, 63), (868, 16, 945, 63))
        if any(sum(min(rgb) > 125 for rgb in image.crop(box).getdata()) >= 12 for box in buttons):
            return False
        has_labels = labels_visible(image, (493, 691, 889))
        if screen == "release_inspect":
            return not has_labels and image.crop((140, 180, 820, 445)).getcolors(64) is None
        return has_labels
    if screen == "order_labels":
        return len(centers) == 3 and labels_visible(image, centers)

    if screen in ("victory", "victory_dismissed"):
        if visible(image, "menu") or visible(image, "settings"):
            return False
        probes = [(260, 175), (700, 175), (260, 335), (700, 335)]
        panel = all(max(abs(a - b) for a, b in zip(image.getpixel(point), (38, 56, 60))) <= 4 for point in probes)
        return panel if screen == "victory" else not panel

    if screen == "performance_report":
        # Sample the opaque dialog background across both report sections.
        probes = [(130, 100), (145, 390), (825, 130), (810, 450), (480, 50)]
        return all(max(abs(channel - 64) for channel in image.getpixel(point)) <= 3 for point in probes)

    # On a fresh session the first order is centered in the carousel region.
    # Its paper manifest and the next two are visible to the right.
    return labels_visible(image, (493, 691, 889))


def pin_closeup(image):
    if three_cutout_labels(image):
        return False
    width, height = image.size
    # In a centered close-up the red head and dark metal point form one
    # tall silhouette. Ignore the edges and bottom status toast.
    pixels = image.load()
    center = width // 2
    red_rows = []
    for y in range(round(height * 0.06), round(height * 0.85)):
        red = sum(r > 95 and r - g > 38 and r - b > 42
                  for r, g, b in (pixels[x, y]
                                  for x in range(center - width // 7, center + width // 7)))
        if red >= height * 0.045:
            red_rows.append(y)
    if len(red_rows) < height * 0.4:
        return False
    tip = red_rows[-1]
    for y in range(tip + 1, round(height * 0.86)):
        if any(max(pixels[x, y]) <= 35 for x in range(center - width // 45, center + width // 45)):
            tip = y
        elif y - tip > 2:
            break
    return tip - red_rows[0] + 1 >= height * 0.60


def cutout_label_spans(image):
    width, height = image.size
    rows = range(round(height * 0.76), round(height * 0.89))
    columns = []
    for x in range(width):
        paper = 0
        for y in rows:
            r, g, b = image.getpixel((x, y))
            paper += r > 170 and r > g > b and r - b > 18
        columns.append(paper >= len(rows) * 0.45)
    spans = []
    x = 0
    for paper, run in groupby(columns):
        length = sum(1 for _ in run)
        if paper and length >= width * 0.10:
            spans.append((x, x + length))
        x += length
    return spans


def three_cutout_labels(image):
    spans = cutout_label_spans(image)
    return len(spans) == 3 and spans[0][0] > image.width * 0.015 and spans[-1][1] < image.width * 0.985


def labels_visible(image, centers):
    for x in centers:
        region = image.crop((x - 55, 418, x + 55, 461))
        pixels = [region.getpixel((x, y)) for y in range(0, region.height, 3) for x in range(0, region.width, 3)]
        if sum(r > 170 and r > g > b and r - b > 18 for r, g, b in pixels) < len(pixels) * .4:
            return False
    return True


if __name__ == "__main__":
    with Image.open(sys.argv[2]) as screenshot:
        sys.exit(0 if visible(screenshot.convert("RGB"), sys.argv[1], tuple(map(int, sys.argv[3:]))) else 1)
