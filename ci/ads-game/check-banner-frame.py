"""Reject frames with a blank ad slot in the game-owned banner dialog."""
import re
import sys
import xml.etree.ElementTree as ET

from PIL import Image

frame, hierarchy = sys.argv[1:]
for container in ET.parse(hierarchy).iter("node"):
    if container.get("class") != "android.widget.LinearLayout":
        continue
    siblings = {node.get("text"): node for node in container}
    if "Тестовая реклама" in siblings and "Продолжить" in siblings:
        title = siblings["Тестовая реклама"]
        button = siblings["Продолжить"]
        break
else:
    sys.exit("Banner dialog controls are missing")

title_left, _, title_right, top = map(int, re.findall(r"\d+", title.attrib["bounds"]))
button_left, bottom, button_right, _ = map(int, re.findall(r"\d+", button.attrib["bounds"]))
left, right = max(title_left, button_left), min(title_right, button_right)
with Image.open(frame) as image:
    if not (0 <= left < right <= image.width and 0 <= top < bottom <= image.height):
        sys.exit("Banner slot bounds do not match the captured frame")
    inset_x, inset_y = (right - left) // 10, (bottom - top) // 10
    creative = image.convert("RGB").crop(
        (left + inset_x, top + inset_y, right - inset_x, bottom - inset_y)
    )
    if creative.getcolors(8) is not None:
        sys.exit("Banner slot is blank or nearly uniform")
print("Banner slot contains visible detail")
