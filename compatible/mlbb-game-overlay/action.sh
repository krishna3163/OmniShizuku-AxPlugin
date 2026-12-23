#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_mlbb_overlay"
MODE_FILE="$STATE_DIR/mode"
PKG="com.mobile.legends"
mkdir -p "$STATE_DIR"

if ! pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
    echo "[MLBB Overlay Safe] $PKG is not installed; no changes made."
    exit 0
fi

CUR="$(cat "$MODE_FILE" 2>/dev/null)"
if [ "$CUR" = "90" ]; then
    cmd game mode performance "$PKG" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$PKG" mode=2,downscaleFactor=0.8,fps=120 >/dev/null 2>&1 || true
    echo "120" > "$MODE_FILE"
    echo "[MLBB Overlay Safe] Switched $PKG overlay to 120fps (0.8x)."
elif [ "$CUR" = "120" ]; then
    cmd game mode standard "$PKG" >/dev/null 2>&1 || true
    cmd device_config delete game_overlay "$PKG" >/dev/null 2>&1 || true
    echo "off" > "$MODE_FILE"
    echo "[MLBB Overlay Safe] Reset $PKG to standard game mode."
else
    cmd game mode performance "$PKG" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$PKG" mode=2,downscaleFactor=0.8,fps=90 >/dev/null 2>&1 || true
    echo "90" > "$MODE_FILE"
    echo "[MLBB Overlay Safe] Switched $PKG overlay to 90fps (0.8x)."
fi
