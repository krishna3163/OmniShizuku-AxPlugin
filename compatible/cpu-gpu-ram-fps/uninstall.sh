#!/system/bin/sh
STATE_FILE="/data/local/tmp/cpu_gpu_ram_fps.state"
BACKUP_FILE="/data/local/tmp/cpu_gpu_ram_fps.bak"
restore_val() {
  [ -z "$2" ] || [ "$2" = "null" ] && settings delete global "$1" >/dev/null 2>&1 || settings put global "$1" "$2" >/dev/null 2>&1 || true
}
if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  restore_val cached_apps_freezer "$cached_apps_freezer"
  restore_val adaptive_battery_management_enabled "$adaptive_battery"
  if [ "$adaptive_saver" = "true" ] || [ "$adaptive_saver" = "false" ]; then
    cmd power set-adaptive-power-saver-enabled "$adaptive_saver" >/dev/null 2>&1 || true
  fi
  rm -f "$BACKUP_FILE"
fi
rm -f "$STATE_FILE"
echo "CPU-GPU-RAM-FPS: uninstalled and restored."
