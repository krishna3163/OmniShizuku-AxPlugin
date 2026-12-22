#!/system/bin/sh
MODDIR=${0%/*}
rm -f "$MODDIR/mode.conf"
settings delete global sync_max_retry_delay_in_seconds 2>/dev/null
settings delete global sync_min_gather_delay_in_seconds 2>/dev/null
settings put global wifi_scan_always_enabled 1 2>/dev/null
echo "[BatteryOptimizer] Defaults restored."
