#!/usr/bin/env bash
# Repacks the two plugin zips in-place using the fixed scripts in fixed/.
# Run from the repository root after checking out this branch.
set -euo pipefail

repack_gmso() {
    local dir="plugins/GMS-Optimizer(23042026-released)"
    local zip="$dir/GMS-Optimizer(23042026-released).zip"
    local tmp
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' RETURN

    unzip -qo "$zip" -d "$tmp"
    cp "$dir/fixed/service.sh" "$tmp/service.sh"
    chmod +x "$tmp/service.sh"
    (cd "$tmp" && sha256sum service.sh | awk '{print $1}' > service.sh.sha256)
    rm -f "$zip"
    (cd "$tmp" && zip -qr "$(pwd)/../../$zip" . 2>/dev/null || python3 - "$zip" << 'PY'
import os, sys, zipfile
out_zip = os.path.abspath(os.path.join(sys.argv[1]))
PY
)
    python3 - "$tmp" "$zip" << 'PY'
import os, sys, zipfile
src, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, "w", compression=zipfile.ZIP_DEFLATED) as zf:
    for root, dirs, files in os.walk(src):
        dirs.sort(); files.sort()
        for f in files:
            p = os.path.join(root, f)
            zf.write(p, os.path.relpath(p, src))
PY
    echo "[OK] Repacked $zip"
}

repack_exsimple() {
    local dir="plugins/EX-SIMPLE[V10.3.8]"
    local zip="$dir/EX-SIMPLE[V10.3.8].zip"
    local tmp
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' RETURN

    unzip -qo "$zip" -d "$tmp"
    cp "$dir/fixed/service.sh" "$tmp/service.sh"
    cp "$dir/fixed/system/bin/setup.sh" "$tmp/system/bin/setup.sh"
    cp "$dir/fixed/system/bin/performance.sh" "$tmp/system/bin/performance.sh"
    cp "$dir/fixed/system/bin/reset.sh" "$tmp/system/bin/reset.sh"
    chmod +x "$tmp/service.sh" "$tmp/system/bin/setup.sh" "$tmp/system/bin/performance.sh" "$tmp/system/bin/reset.sh"
    python3 - "$tmp" "$zip" << 'PY'
import os, sys, zipfile
src, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, "w", compression=zipfile.ZIP_DEFLATED) as zf:
    for root, dirs, files in os.walk(src):
        dirs.sort(); files.sort()
        for f in files:
            p = os.path.join(root, f)
            zf.write(p, os.path.relpath(p, src))
PY
    echo "[OK] Repacked $zip"
}

repack_gmso
repack_exsimple
