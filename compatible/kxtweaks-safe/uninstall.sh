#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_kxtweaks"
BACKUP_FILE="$STATE_DIR/backup.env"

cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled true >/dev/null 2>&1 || true
if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.hwui.renderer "$HWUI_RENDERER" >/dev/null 2>&1 || true
    setprop debug.renderengine.backend "$RENDER_BACKEND" >/dev/null 2>&1 || true
    setprop debug.hwui.use_hint_manager "$HWUI_HINT" >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[KxTweaks Safe] Restored original power mode and renderer hints."
