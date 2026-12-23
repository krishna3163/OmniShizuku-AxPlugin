#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_renz_fps"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "PEAK_RR=$(settings get system peak_refresh_rate 2>/dev/null)"
        echo "MIN_RR=$(settings get system min_refresh_rate 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

CUR="$(cat "$MODE_FILE" 2>/dev/null)"
case "$CUR" in
    60)
        settings put system peak_refresh_rate 90.0 >/dev/null 2>&1 || true
        echo "90" > "$MODE_FILE"
        echo "[Renz FPS Safe] Switched peak refresh rate to 90Hz."
        ;;
    90)
        settings put system peak_refresh_rate 120.0 >/dev/null 2>&1 || true
        echo "120" > "$MODE_FILE"
        echo "[Renz FPS Safe] Switched peak refresh rate to 120Hz."
        ;;
    120)
        if [ -f "$BACKUP_FILE" ]; then
            . "$BACKUP_FILE"
            restore_setting system peak_refresh_rate "$PEAK_RR"
            restore_setting system min_refresh_rate "$MIN_RR"
        fi
        echo "default" > "$MODE_FILE"
        echo "[Renz FPS Safe] Restored default refresh rate."
        ;;
    *)
        settings put system peak_refresh_rate 60.0 >/dev/null 2>&1 || true
        echo "60" > "$MODE_FILE"
        echo "[Renz FPS Safe] Switched peak refresh rate to 60Hz."
        ;;
esac
