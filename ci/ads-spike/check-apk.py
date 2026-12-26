import sys
import xml.etree.ElementTree as ET

root = ET.parse(sys.argv[1]).getroot()
android = "{http://schemas.android.com/apk/res/android}"
permissions = {
    node.get(android + "name")
    for node in root
    if node.tag.startswith("uses-permission")
}
app = root.find("application")
metadata = {
    node.get(android + "name"): node.get(android + "value")
    for node in app.findall("meta-data")
}
providers = {node.get(android + "name") for node in app.findall("provider")}
if "com.google.android.gms.permission.AD_ID" in permissions:
    sys.exit("Advertising ID permission is present")
if "com.yandex.mobile.ads.core.initializer.YandexAdsInitializeProvider" not in providers:
    sys.exit("Yandex Ads provider is absent")
if metadata.get("com.yandex.mobile.ads.AUTOMATIC_SDK_INITIALIZATION") != "false":
    sys.exit("Yandex Ads automatic initialization is not disabled")
print("PASS: SDK included, automatic initialization disabled, AD_ID absent")
