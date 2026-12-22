#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gaming_fix_lag"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

GAMES="com.garena.game.codm com.mobile.legends com.netease.newspike"

apply_on() {
    for pkg in $GAMES; do
        if pm path "$pkg" >/dev/null 2>&1; then
            cmd device_config put game_overlay "$pkg" "mode=2,fps=120,downscaleFactor=0.8" >/dev/null 2>&1 || true
            cmd game set --mode 2 --downscale 0.8 "$pkg" >/dev/null 2>&1 || true
        fi
    done
    echo "on" > "$MODE_FILE"
    echo "[Gaming Fix Lag] Applied safe Game Mode overlay (0.8x/120fps) to installed supported games."
}

apply_on
