#!/system/bin/sh
STATE_FILE="/data/local/tmp/cpu_gpu_ram_fps.state"
BACKUP_FILE="/data/local/tmp/cpu_gpu_ram_fps.bak"
MODDIR="${0%/*}"
restore_val() {
  [ -z "$2" ] || [ "$2" = "null" ] && settings delete global "$1" >/dev/null 2>&1 || settings put global "$1" "$2" >/dev/null 2>&1 || true
}
CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_val cached_apps_freezer "$cached_apps_freezer"
    restore_val adaptive_battery_management_enabled "$adaptive_battery"
    if [ "$adaptive_saver" = "true" ] || [ "$adaptive_saver" = "false" ]; then
      cmd power set-adaptive-power-saver-enabled "$adaptive_saver" >/dev/null 2>&1 || true
    fi
  fi
  echo "disabled" > "$STATE_FILE"
  echo "CPU-GPU-RAM-FPS: disabled and restored."
else
  sh "$MODDIR/service.sh"
fi
