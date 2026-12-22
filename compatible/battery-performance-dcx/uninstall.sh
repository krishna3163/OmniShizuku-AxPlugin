#!/system/bin/sh
settings delete global cached_apps_freezer 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
cmd wifi set-scan-always-available enabled 2>/dev/null
setprop debug.sf.latch_unsignaled 0 2>/dev/null
setprop debug.sf.auto_latch_unsignaled 0 2>/dev/null
echo "[Battery & Perf] Defaults restored cleanly."
