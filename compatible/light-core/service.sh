#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_light_core"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "PEAK_RR=$(settings get system peak_refresh_rate 2>/dev/null)"
        echo "HWUI_RENDERER=$(getprop debug.hwui.renderer 2>/dev/null)"
        echo "RENDER_BACKEND=$(getprop debug.renderengine.backend 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

settings put system peak_refresh_rate 120.0 >/dev/null 2>&1 || true
setprop debug.hwui.renderer skiagl >/dev/null 2>&1 || true
setprop debug.renderengine.backend skiaglthreaded >/dev/null 2>&1 || true
echo "active" > "$MODE_FILE"
echo "[Light Core Safe] Applied SkiaGL + 120Hz peak refresh hint."
