#!/usr/bin/env python3
"""Packages compatible/<plugin>/ folders into installable OmniShizuku ZIPs under dist/."""
import os
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
COMPAT_DIR = ROOT / "compatible"
DIST_DIR = ROOT / "dist"


def main() -> None:
    DIST_DIR.mkdir(parents=True, exist_ok=True)
    for plugin_dir in sorted(p for p in COMPAT_DIR.iterdir() if p.is_dir()):
        zip_path = DIST_DIR / f"{plugin_dir.name}.zip"
        with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
            for file_path in sorted(plugin_dir.rglob("*")):
                if file_path.is_file():
                    arcname = file_path.relative_to(plugin_dir).as_posix()
                    zf.write(file_path, arcname)
        print(f"Built {zip_path.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
