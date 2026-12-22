#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gx_pride"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "HWUI_TARGET=$(getprop debug.hwui.target_power_time_percent 2>/dev/null)" > "$BACKUP_FILE"
fi

cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
setprop debug.hwui.target_power_time_percent 60 >/dev/null 2>&1 || true
echo "performance" > "$MODE_FILE"
echo "[GxPride Safe] Performance mode enabled."
