#!/system/bin/sh
settings put global window_animation_scale 0 2>/dev/null
settings put global transition_animation_scale 0 2>/dev/null
settings put global animator_duration_scale 0 2>/dev/null
settings put secure long_press_timeout 180 2>/dev/null
settings put secure multi_press_timeout 200 2>/dev/null
settings put global game_driver_all_apps 1 2>/dev/null
settings put global settings_enable_monitor_phantom_procs false 2>/dev/null
settings put global app_standby_enabled 0 2>/dev/null
cmd display set-match-content-frame-rate-pref 1 2>/dev/null
cmd activity memory-factor set 0 2>/dev/null
echo "[+] ARISE FREE MODULE applied safely."
