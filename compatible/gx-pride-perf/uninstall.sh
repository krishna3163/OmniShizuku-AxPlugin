#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_gx_pride"
BACKUP_FILE="$STATE_DIR/backup.env"

cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled true >/dev/null 2>&1 || true
if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.hwui.target_power_time_percent "$HWUI_TARGET" >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[GxPride Safe] Restored balanced power mode and original HWUI target."
