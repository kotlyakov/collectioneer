"""Reject frames where the banner WebView has no visible content."""
import re
import sys
import xml.etree.ElementTree as ET

from PIL import Image

frame, hierarchy = sys.argv[1:]
webview = next(
    (node for node in ET.parse(hierarchy).iter("node")
     if node.get("class") == "android.webkit.WebView"),
    None,
)
if webview is None:
    sys.exit("Banner WebView is missing")
left, top, right, bottom = map(int, re.findall(r"\d+", webview.attrib["bounds"]))
# Keep system bars and the edges of the slot out of the color check.
inset_x = (right - left) // 10
inset_y = (bottom - top) // 10
with Image.open(frame) as image:
    creative = image.convert("RGB").crop(
        (left + inset_x, top + inset_y, right - inset_x, bottom - inset_y)
    )
    if creative.getcolors(8) is not None:
        sys.exit("Banner WebView is blank or nearly uniform")
print("Banner WebView contains visible detail")
