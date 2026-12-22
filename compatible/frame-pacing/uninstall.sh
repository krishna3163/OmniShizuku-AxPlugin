#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_frame_pacing"
BACKUP_FILE="$STATE_DIR/backup.env"

if [ -f "$BACKUP_FILE" ]; then
    while IFS='=' read -r key val; do
        [ -z "$key" ] && continue
        setprop "$key" "$val" >/dev/null 2>&1 || true
    done < "$BACKUP_FILE"
    rm -f "$BACKUP_FILE"
    rmdir "$STATE_DIR" 2>/dev/null || true
    echo "[FramePacing] Restored original SurfaceFlinger/HWUI property values."
else
    echo "[FramePacing] No backup file found; leaving current system properties untouched."
fi
