#!/system/bin/sh
STATE_FILE="/data/local/tmp/cmd_tweaks_lite.state"
BACKUP_FILE="/data/local/tmp/cmd_tweaks_lite.bak"

backup_once() {
  [ -f "$BACKUP_FILE" ] && return 0
  {
    echo "cached_apps_freezer=$(settings get global cached_apps_freezer 2>/dev/null)"
    echo "adaptive_battery=$(settings get global adaptive_battery_management_enabled 2>/dev/null)"
    echo "app_standby=$(settings get global app_standby_enabled 2>/dev/null)"
    echo "adaptive_saver=$(cmd power get-adaptive-power-saver-enabled 2>/dev/null | tr -d '\r')"
  } > "$BACKUP_FILE"
}

backup_once
settings put global cached_apps_freezer 1 >/dev/null 2>&1 || true
settings put global adaptive_battery_management_enabled 1 >/dev/null 2>&1 || true
settings put global app_standby_enabled 1 >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
echo "performance" > "$STATE_FILE"
echo "CMD-Tweaks Lite: Performance mode enabled (safe Shizuku settings only)."
