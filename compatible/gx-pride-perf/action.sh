#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gx_pride"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "performance" ]; then
    cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
    cmd power set-adaptive-power-saver-enabled true >/dev/null 2>&1 || true
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        setprop debug.hwui.target_power_time_percent "$HWUI_TARGET" >/dev/null 2>&1 || true
    fi
    echo "balanced" > "$MODE_FILE"
    echo "[GxPride Safe] Switched to Balanced mode."
else
    cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
    cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
    setprop debug.hwui.target_power_time_percent 60 >/dev/null 2>&1 || true
    echo "performance" > "$MODE_FILE"
    echo "[GxPride Safe] Switched to Performance mode."
fi
