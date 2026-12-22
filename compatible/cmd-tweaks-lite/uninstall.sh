#!/system/bin/sh
STATE_FILE="/data/local/tmp/cmd_tweaks_lite.state"
BACKUP_FILE="/data/local/tmp/cmd_tweaks_lite.bak"

restore_val() {
  ns="$1"; key="$2"; val="$3"
  if [ -z "$val" ] || [ "$val" = "null" ]; then
    settings delete "$ns" "$key" >/dev/null 2>&1 || true
  else
    settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
  fi
}

if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  restore_val global cached_apps_freezer "$cached_apps_freezer"
  restore_val global adaptive_battery_management_enabled "$adaptive_battery"
  restore_val global app_standby_enabled "$app_standby"
  if [ "$adaptive_saver" = "true" ] || [ "$adaptive_saver" = "false" ]; then
    cmd power set-adaptive-power-saver-enabled "$adaptive_saver" >/dev/null 2>&1 || true
  fi
  rm -f "$BACKUP_FILE"
fi
rm -f "$STATE_FILE"
echo "CMD-Tweaks Lite: uninstalled and previous settings restored."
