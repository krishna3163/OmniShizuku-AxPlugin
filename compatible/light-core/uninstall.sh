#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_light_core"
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
    setprop debug.hwui.renderer "$HWUI_RENDERER" >/dev/null 2>&1 || true
    setprop debug.renderengine.backend "$RENDER_BACKEND" >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[Light Core Safe] Restored original settings."
