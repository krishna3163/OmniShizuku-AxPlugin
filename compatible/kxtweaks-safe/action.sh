#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_kxtweaks"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "performance" ]; then
    cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
    cmd power set-adaptive-power-saver-enabled true >/dev/null 2>&1 || true
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        setprop debug.hwui.renderer "$HWUI_RENDERER" >/dev/null 2>&1 || true
        setprop debug.renderengine.backend "$RENDER_BACKEND" >/dev/null 2>&1 || true
        setprop debug.hwui.use_hint_manager "$HWUI_HINT" >/dev/null 2>&1 || true
    fi
    echo "balanced" > "$MODE_FILE"
    echo "[KxTweaks Safe] Switched to Balanced mode."
else
    cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
    cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
    setprop debug.hwui.use_hint_manager 1 >/dev/null 2>&1 || true
    setprop debug.hwui.renderer vulkan >/dev/null 2>&1 || true
    setprop debug.renderengine.backend skiavkthreaded >/dev/null 2>&1 || true
    echo "performance" > "$MODE_FILE"
    echo "[KxTweaks Safe] Switched to Performance mode."
fi
