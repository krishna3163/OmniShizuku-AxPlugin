#!/system/bin/sh
STATE_FILE="/data/local/tmp/cpu_gpu_tweak.state"
BACKUP_FILE="/data/local/tmp/cpu_gpu_tweak.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "use_hint=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
    echo "adaptive_saver=$(cmd power get-adaptive-power-saver-enabled 2>/dev/null | tr -d '\r')"
  } > "$BACKUP_FILE"
fi
cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
setprop debug.hwui.use_hint_manager true >/dev/null 2>&1 || true
echo "enabled" > "$STATE_FILE"
echo "CPU-GPU Tweak: enabled safe performance hints."
