#!/system/bin/sh
cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd power set-adaptive-power-saver-enabled true 2>/dev/null
cmd display set-match-content-frame-rate-pref 0 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null
settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null
setprop debug.sf.use_frame_rate_priority 0 2>/dev/null
setprop debug.hwui.use_hint_manager false 2>/dev/null
echo "[AX HyperBoost] Defaults restored safely."
