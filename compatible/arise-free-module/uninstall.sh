#!/system/bin/sh
settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null
settings put secure long_press_timeout 400 2>/dev/null
settings put secure multi_press_timeout 300 2>/dev/null
settings put global game_driver_all_apps 0 2>/dev/null
settings delete global settings_enable_monitor_phantom_procs 2>/dev/null
settings put global app_standby_enabled 1 2>/dev/null
cmd activity memory-factor set 1 2>/dev/null
echo "[+] ARISE FREE MODULE uninstalled and defaults restored."
