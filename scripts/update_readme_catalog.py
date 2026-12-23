#!/usr/bin/env python3
"""Regenerates the awesome-shizuku style #001-#565 plugin list inside README.md."""
import os
import re
from collections import defaultdict
from urllib.parse import quote

CAT_ORDER = [
    ("fps-game", "FPS boosters & game modes", r"fps|game|gaming|codm|mlbb|pubg|blood|free.?fire|bgmi|esport|turbo|booster|tuner|aim|smooth|lag|potato|unreal|uec"),
    ("graphics-display", "Graphics, renderers & display", r"skia|vulkan|gpu|hwui|render|surfaceflinger|refresh|hz|dpi|res|winscale|frame|pacing|shader|gltool|blur|display|visual"),
    ("perf-cpu-ram", "Performance & CPU/RAM tweaks", r"perf|cpu|ram|vram|core|speed|boost|optimi|tweak|hyper|ultra|light|zen|viper|super|pro|max|fast|smart|power|engine|arise|simple|kx|ex-|spect|fred|xylo|zyv|vex|vyx"),
    ("battery-thermal", "Battery, charging & thermal", r"battery|charg|thermal|cool|heat|temp|angel|mitsu|idle|doze|sleep|saver"),
    ("network-dns", "Network, DNS & connectivity", r"dns|net|wifi|ping|tcp|guard|signal|lte|5g"),
    ("system-tools", "System tools, audio & utilities", r"shizuku|axmanager|bootloop|clean|sound|audio|vol|viper4|setedit|app|apk|log|bugreport|crash|fix|env|action|customize|service|script|mountify|cop|spoof|unisoc|snapdragon|mediatek|infinix|tecno|poco|realme|xiaomi|samsung|s26"),
    ("other", "Other plugins & resources", r".*"),
]


def categorize(name: str):
    low = name.lower()
    for slug, title, pat in CAT_ORDER:
        if re.search(pat, low):
            return slug, title
    return "other", "Other plugins & resources"


def describe_folder(folder_path: str):
    files = sorted(os.listdir(folder_path)) if os.path.isdir(folder_path) else []
    payloads = [f for f in files if f.lower() != "readme.md"]
    if not payloads:
        return "Metadata / README only (no archive)", "`meta`"
    f = payloads[0]
    ext = os.path.splitext(f)[1].lower().lstrip(".") or "bin"
    sz = os.path.getsize(os.path.join(folder_path, f))
    sz_str = f"{sz / (1024 * 1024):.1f} MB" if sz >= 1024 * 1024 else f"{max(1, sz // 1024)} KB"
    kind_map = {
        "zip": "Plugin archive",
        "apk": "Standalone Android app",
        "sh": "Shell script",
        "txt": "Config/text snippet",
        "lua": "Lua script",
    }
    desc = f"{kind_map.get(ext, 'Resource file')} (`{f}`)"
    return desc, f"`{ext}` `{sz_str}`"


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    plugins_dir = os.path.join(root, "plugins")
    readme_path = os.path.join(root, "README.md")
    entries = sorted(os.listdir(plugins_dir))

    buckets = defaultdict(list)
    for idx, name in enumerate(entries, start=1):
        slug, _ = categorize(name)
        desc, tags = describe_folder(os.path.join(plugins_dir, name))
        buckets[slug].append((idx, name, desc, tags))

    out = ["<!-- PLUGIN_CATALOG_START -->", ""]
    for slug, title, _ in CAT_ORDER:
        items = buckets.get(slug, [])
        if not items:
            continue
        out.append(f'<a id="{slug}"></a>')
        out.append(f"### {title} ({len(items)})")
        out.append("")
        for idx, name, desc, tags in items:
            url = f"https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/{quote(name)}"
            out.append(f"* [#{idx:03d} {name}]({url}) - {desc} {tags}")
        out.append("")

    out.append("<!-- PLUGIN_CATALOG_END -->")
    block = "\n".join(out)

    with open(readme_path, "r", encoding="utf-8") as f:
        text = f.read()

    if "<!-- PLUGIN_CATALOG_START -->" in text and "<!-- PLUGIN_CATALOG_END -->" in text:
        new_text = re.sub(
            r"<!-- PLUGIN_CATALOG_START -->.*?<!-- PLUGIN_CATALOG_END -->",
            block,
            text,
            flags=re.S,
        )
    else:
        new_text = text.rstrip() + "\n\n" + block + "\n"

    with open(readme_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(new_text)
    print(f"Updated {readme_path} with {len(entries)} entries in awesome-shizuku style.")


if __name__ == "__main__":
    main()
