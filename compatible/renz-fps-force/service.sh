#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_renz_fps"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "PEAK_RR=$(settings get system peak_refresh_rate 2>/dev/null)"
        echo "MIN_RR=$(settings get system min_refresh_rate 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

TARGET="$(cat "$MODE_FILE" 2>/dev/null)"
case "$TARGET" in
    60|90|120) ;;
    *) TARGET="90" ;;
esac

settings put system peak_refresh_rate "${TARGET}.0" >/dev/null 2>&1 || true
echo "$TARGET" > "$MODE_FILE"
echo "[Renz FPS Safe] Applied peak refresh rate target: ${TARGET}Hz."
