#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_kxtweaks"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "HWUI_RENDERER=$(getprop debug.hwui.renderer 2>/dev/null)"
        echo "RENDER_BACKEND=$(getprop debug.renderengine.backend 2>/dev/null)"
        echo "HWUI_HINT=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
setprop debug.hwui.use_hint_manager 1 >/dev/null 2>&1 || true
setprop debug.hwui.renderer vulkan >/dev/null 2>&1 || true
setprop debug.renderengine.backend skiavkthreaded >/dev/null 2>&1 || true
echo "performance" > "$MODE_FILE"
echo "[KxTweaks Safe] Performance mode with SkiaVK enabled."
