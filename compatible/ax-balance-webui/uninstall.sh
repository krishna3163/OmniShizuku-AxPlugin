#!/system/bin/sh
settings delete global cached_apps_freezer 2>/dev/null
settings put global app_standby_enabled 1 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
echo "[AX Balance] Defaults restored."
