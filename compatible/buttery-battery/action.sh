#!/system/bin/sh
STATE_FILE="/data/local/tmp/buttery_battery.state"
BACKUP_FILE="/data/local/tmp/buttery_battery.bak"
MODDIR="${0%/*}"

restore_val() {
  ns="$1"
  key="$2"
  val="$3"
  if [ -z "$val" ] || [ "$val" = "null" ]; then
    settings delete "$ns" "$key" >/dev/null 2>&1 || true
  else
    settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
  fi
}

disable_battery() {
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_val global cached_apps_freezer "$cached_apps_freezer"
    restore_val global adaptive_battery_management_enabled "$adaptive_battery"
    restore_val global app_standby_enabled "$app_standby"
    if [ "$adaptive_saver" = "true" ] || [ "$adaptive_saver" = "false" ]; then
      cmd power set-adaptive-power-saver-enabled "$adaptive_saver" >/dev/null 2>&1 || true
    fi
  else
    settings delete global cached_apps_freezer >/dev/null 2>&1 || true
    settings put global adaptive_battery_management_enabled 1 >/dev/null 2>&1 || true
    settings put global app_standby_enabled 1 >/dev/null 2>&1 || true
    cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
  fi
  echo "disabled" > "$STATE_FILE"
  echo "Buttery Battery: restored previous battery settings."
}

CURRENT_STATE="disabled"
[ -f "$STATE_FILE" ] && CURRENT_STATE="$(cat "$STATE_FILE" 2>/dev/null)"

if [ "$CURRENT_STATE" = "enabled" ]; then
  disable_battery
else
  sh "$MODDIR/service.sh"
fi
