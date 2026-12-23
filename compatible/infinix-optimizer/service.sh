#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_infinix_opt"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
PKG="com.garena.game.codm"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "PEAK_RR=$(settings get system peak_refresh_rate 2>/dev/null)"
        echo "MIN_RR=$(settings get system min_refresh_rate 2>/dev/null)"
        echo "LOW_POWER_STICKY=$(settings get global low_power_mode_sticky 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
settings put global low_power_mode_sticky 0 >/dev/null 2>&1 || true
settings put system peak_refresh_rate 120.0 >/dev/null 2>&1 || true

if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
    cmd game mode performance "$PKG" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$PKG" mode=2,downscaleFactor=0.8,fps=120 >/dev/null 2>&1 || true
fi

echo "performance" > "$MODE_FILE"
echo "[Infinix Optimizer Safe] Performance mode enabled."
