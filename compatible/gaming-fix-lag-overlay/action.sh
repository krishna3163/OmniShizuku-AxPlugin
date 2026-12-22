#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gaming_fix_lag"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

GAMES="com.garena.game.codm com.mobile.legends com.netease.newspike"
CUR="$(cat "$MODE_FILE" 2>/dev/null)"

if [ "$CUR" = "on" ]; then
    for pkg in $GAMES; do
        if pm path "$pkg" >/dev/null 2>&1; then
            cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
            cmd game set --mode standard --downscale disable "$pkg" >/dev/null 2>&1 || true
        fi
    done
    echo "off" > "$MODE_FILE"
    echo "[Gaming Fix Lag] Restored default Game Mode overlays."
else
    for pkg in $GAMES; do
        if pm path "$pkg" >/dev/null 2>&1; then
            cmd device_config put game_overlay "$pkg" "mode=2,fps=120,downscaleFactor=0.8" >/dev/null 2>&1 || true
            cmd game set --mode 2 --downscale 0.8 "$pkg" >/dev/null 2>&1 || true
        fi
    done
    echo "on" > "$MODE_FILE"
    echo "[Gaming Fix Lag] Enabled Game Mode overlays (0.8x/120fps) for installed supported games."
fi
