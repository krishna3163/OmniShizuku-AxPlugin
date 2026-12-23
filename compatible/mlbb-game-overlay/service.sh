#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_mlbb_overlay"
MODE_FILE="$STATE_DIR/mode"
PKG="com.mobile.legends"
mkdir -p "$STATE_DIR"

if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
    cmd game mode performance "$PKG" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$PKG" mode=2,downscaleFactor=0.8,fps=90 >/dev/null 2>&1 || true
    echo "90" > "$MODE_FILE"
    echo "[MLBB Overlay Safe] Applied 90fps (0.8x) performance overlay for $PKG."
else
    echo "absent" > "$MODE_FILE"
    echo "[MLBB Overlay Safe] $PKG is not installed; no changes made."
fi
