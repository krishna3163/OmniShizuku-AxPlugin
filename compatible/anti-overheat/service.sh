#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

settings put global sustained_performance_mode 1 2>/dev/null
settings put global cached_apps_freezer 1 2>/dev/null
settings put global background_process_limit 3 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
cmd display set-match-content-frame-rate-pref 0 2>/dev/null

setprop debug.hwui.renderer skiagl 2>/dev/null
setprop debug.hwui.use_buffer_age true 2>/dev/null
setprop debug.hwui.target_cpu_time_percent 50 2>/dev/null
setprop debug.hwui.target_gpu_time_percent 50 2>/dev/null
echo "[Anti Overheat] Cool sustained-performance profile applied."
