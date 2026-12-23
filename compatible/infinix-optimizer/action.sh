#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_infinix_opt"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
PKG="com.garena.game.codm"
mkdir -p "$STATE_DIR"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "performance" ]; then
    cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        restore_setting system peak_refresh_rate "$PEAK_RR"
        restore_setting system min_refresh_rate "$MIN_RR"
        restore_setting global low_power_mode_sticky "$LOW_POWER_STICKY"
    fi
    if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
        cmd game mode standard "$PKG" >/dev/null 2>&1 || true
        cmd device_config delete game_overlay "$PKG" >/dev/null 2>&1 || true
    fi
    echo "balanced" > "$MODE_FILE"
    echo "[Infinix Optimizer Safe] Restored Balanced mode."
else
    cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
    settings put global low_power_mode_sticky 0 >/dev/null 2>&1 || true
    settings put system peak_refresh_rate 120.0 >/dev/null 2>&1 || true
    if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
        cmd game mode performance "$PKG" >/dev/null 2>&1 || true
        cmd device_config put game_overlay "$PKG" mode=2,downscaleFactor=0.8,fps=120 >/dev/null 2>&1 || true
    fi
    echo "performance" > "$MODE_FILE"
    echo "[Infinix Optimizer Safe] Switched to Performance mode."
fi
