#!/system/bin/sh
MODDIR=${0%/*}
MODE="balance"
[ -f "$MODDIR/mode.conf" ] && MODE=$(cat "$MODDIR/mode.conf")

if [ "$MODE" = "aggressive" ]; then
  settings put global sync_max_retry_delay_in_seconds 7200 2>/dev/null
  settings put global sync_min_gather_delay_in_seconds 1800 2>/dev/null
  settings put global wifi_scan_always_enabled 0 2>/dev/null
  settings put global adaptive_battery_management_enabled 1 2>/dev/null
  echo "[BatteryOptimizer] Aggressive mode applied."
else
  settings put global sync_max_retry_delay_in_seconds 3600 2>/dev/null
  settings put global sync_min_gather_delay_in_seconds 600 2>/dev/null
  settings put global wifi_scan_always_enabled 0 2>/dev/null
  settings put global adaptive_battery_management_enabled 1 2>/dev/null
  echo "[BatteryOptimizer] Balance mode applied."
fi
