#!/system/bin/sh
settings delete global sustained_performance_mode 2>/dev/null
settings delete global cached_apps_freezer 2>/dev/null
settings delete global background_process_limit 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
cmd display set-match-content-frame-rate-pref 0 2>/dev/null

setprop debug.hwui.renderer "" 2>/dev/null
setprop debug.hwui.use_buffer_age "" 2>/dev/null
setprop debug.hwui.target_cpu_time_percent "" 2>/dev/null
setprop debug.hwui.target_gpu_time_percent "" 2>/dev/null
echo "[Anti Overheat] Defaults restored cleanly."
