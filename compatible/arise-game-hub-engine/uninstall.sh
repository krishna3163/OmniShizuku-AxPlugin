#!/system/bin/sh
settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null
setprop debug.performance.tuning 0 2>/dev/null
setprop debug.hwui.renderer "" 2>/dev/null
setprop debug.choreographer.skipwarning 0 2>/dev/null
echo "[+] ARISE Game Hub Engine uninstalled and defaults restored."
