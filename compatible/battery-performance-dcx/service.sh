#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

settings put global cached_apps_freezer 1 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
settings put global app_standby_enabled 1 2>/dev/null
cmd wifi set-scan-always-available disabled 2>/dev/null
setprop debug.sf.latch_unsignaled 1 2>/dev/null
setprop debug.sf.auto_latch_unsignaled 1 2>/dev/null
echo "[Battery & Perf] Balanced profile active."
