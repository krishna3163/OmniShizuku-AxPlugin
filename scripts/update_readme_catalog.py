#!/usr/bin/env python3
"""Regenerates the categorized 565-plugin index inside README.md."""
import os
import re
from collections import defaultdict
from urllib.parse import quote

CAT_ORDER = [
    ("fps-game", "FPS Boosters & Game Modes", r"fps|game|gaming|codm|mlbb|pubg|blood|free.?fire|bgmi|esport|turbo|booster|tuner|aim|smooth|lag|potato|unreal|uec"),
    ("graphics-display", "Graphics, Renderers & Display", r"skia|vulkan|gpu|hwui|render|surfaceflinger|refresh|hz|dpi|res|winscale|frame|pacing|shader|gltool|blur|display|visual"),
    ("perf-cpu-ram", "Performance & CPU/RAM Tweaks", r"perf|cpu|ram|vram|core|speed|boost|optimi|tweak|hyper|ultra|light|zen|viper|super|pro|max|fast|smart|power|engine|arise|simple|kx|ex-|spect|fred|xylo|zyv|vex|vyx"),
    ("battery-thermal", "Battery, Charging & Thermal", r"battery|charg|thermal|cool|heat|temp|angel|mitsu|idle|doze|sleep|saver"),
    ("network-dns", "Network, DNS & Connectivity", r"dns|net|wifi|ping|tcp|guard|signal|lte|5g"),
    ("system-tools", "System Tools, Audio & Utilities", r"shizuku|axmanager|bootloop|clean|sound|audio|vol|viper4|setedit|app|apk|log|bugreport|crash|fix|env|action|customize|service|script|mountify|cop|spoof|unisoc|snapdragon|mediatek|infinix|tecno|poco|realme|xiaomi|samsung|s26"),
    ("other", "Other Plugins & Resources", r".*"),
]


def categorize(name: str):
    low = name.lower()
    for slug, title, pat in CAT_ORDER:
        if re.search(pat, low):
            return slug, title
    return "other", "Other Plugins & Resources"


def detect_features(folder_path: str):
    files = sorted(os.listdir(folder_path)) if os.path.isdir(folder_path) else []
    payloads = [f for f in files if f.lower() != "readme.md"]
    if not payloads:
        return ["Metadata / README only (no archive)"]
    f = payloads[0]
    ext = os.path.splitext(f)[1].lower()
    sz = os.path.getsize(os.path.join(folder_path, f))
    if sz >= 1024 * 1024:
        sz_str = f"{sz / (1024 * 1024):.1f} MB"
    else:
        sz_str = f"{max(1, sz // 1024)} KB"
    kind = {
        ".zip": "Plugin archive (`.zip`)",
        ".apk": "Android app (`.apk`)",
        ".sh": "Shell script (`.sh`)",
        ".txt": "Text/config file (`.txt`)",
        ".lua": "Lua script (`.lua`)",
    }.get(ext, f"File (`{ext or 'binary'}`)")
    return [f"{kind} · `{sz_str}`", f"File: `{f}`"]


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    plugins_dir = os.path.join(root, "plugins")
    readme_path = os.path.join(root, "README.md")
    entries = sorted(os.listdir(plugins_dir))

    buckets = defaultdict(list)
    for idx, name in enumerate(entries, start=1):
        slug, _ = categorize(name)
        feats = detect_features(os.path.join(plugins_dir, name))
        buckets[slug].append((idx, name, feats))

    toc_lines = ["<!-- PLUGIN_CATALOG_START -->", "", "### Plugin Category Index", ""]
    body_lines = []
    for slug, title, _ in CAT_ORDER:
        items = buckets.get(slug, [])
        if not items:
            continue
        toc_lines.append(f"- [{title}](#{slug}) — **{len(items)}**")
        body_lines.extend(["", f"<a id=\"{slug}\"></a>", f"### {title} ({len(items)})", ""])
        for idx, name, feats in items:
            url = f"https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/{quote(name)}"
            bullet = "; ".join(feats)
            body_lines.append(f"- `#{idx:03d}` **[{name}]({url})** — {bullet}")

    toc_lines.append(f"- **Total indexed**: **{len(entries)}**")
    block = "\n".join(toc_lines + body_lines + ["", "<!-- PLUGIN_CATALOG_END -->"])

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
    print(f"Updated {readme_path} with {len(entries)} entries.")


if __name__ == "__main__":
    main()
