#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gaming_fix_lag"
GAMES="com.garena.game.codm com.mobile.legends com.netease.newspike"

for pkg in $GAMES; do
    if pm path "$pkg" >/dev/null 2>&1; then
        cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
        cmd game set --mode standard --downscale disable "$pkg" >/dev/null 2>&1 || true
    fi
done
rm -rf "$STATE_DIR"
echo "[Gaming Fix Lag] Cleared Game Mode overlays for supported games."
