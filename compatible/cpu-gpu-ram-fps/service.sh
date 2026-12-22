#!/system/bin/sh
STATE_FILE="/data/local/tmp/cpu_gpu_ram_fps.state"
BACKUP_FILE="/data/local/tmp/cpu_gpu_ram_fps.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "cached_apps_freezer=$(settings get global cached_apps_freezer 2>/dev/null)"
    echo "adaptive_battery=$(settings get global adaptive_battery_management_enabled 2>/dev/null)"
    echo "adaptive_saver=$(cmd power get-adaptive-power-saver-enabled 2>/dev/null | tr -d '\r')"
  } > "$BACKUP_FILE"
fi
settings put global cached_apps_freezer 1 >/dev/null 2>&1 || true
settings put global adaptive_battery_management_enabled 1 >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
echo "enabled" > "$STATE_FILE"
echo "CPU-GPU-RAM-FPS: applied safe non-root optimizations."
