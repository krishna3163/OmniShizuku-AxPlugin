#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_renz_fps"
BACKUP_FILE="$STATE_DIR/backup.env"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_setting system peak_refresh_rate "$PEAK_RR"
    restore_setting system min_refresh_rate "$MIN_RR"
fi
rm -rf "$STATE_DIR"
echo "[Renz FPS Safe] Restored original refresh-rate settings."
