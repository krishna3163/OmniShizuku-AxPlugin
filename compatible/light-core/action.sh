#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_light_core"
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

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "active" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        restore_setting system peak_refresh_rate "$PEAK_RR"
        setprop debug.hwui.renderer "$HWUI_RENDERER" >/dev/null 2>&1 || true
        setprop debug.renderengine.backend "$RENDER_BACKEND" >/dev/null 2>&1 || true
    fi
    echo "default" > "$MODE_FILE"
    echo "[Light Core Safe] Restored default renderer and refresh rate."
else
    settings put system peak_refresh_rate 120.0 >/dev/null 2>&1 || true
    setprop debug.hwui.renderer skiagl >/dev/null 2>&1 || true
    setprop debug.renderengine.backend skiaglthreaded >/dev/null 2>&1 || true
    echo "active" > "$MODE_FILE"
    echo "[Light Core Safe] Applied SkiaGL + 120Hz peak refresh hint."
fi
