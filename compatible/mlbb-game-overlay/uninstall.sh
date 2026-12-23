#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_mlbb_overlay"
PKG="com.mobile.legends"

if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
    cmd game mode standard "$PKG" >/dev/null 2>&1 || true
    cmd device_config delete game_overlay "$PKG" >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[MLBB Overlay Safe] Restored standard game mode for $PKG."
