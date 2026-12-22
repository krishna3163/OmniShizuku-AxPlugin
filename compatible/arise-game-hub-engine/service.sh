#!/system/bin/sh
settings put global window_animation_scale 0.5 2>/dev/null
settings put global transition_animation_scale 0.5 2>/dev/null
settings put global animator_duration_scale 0.5 2>/dev/null
setprop debug.performance.tuning 1 2>/dev/null
setprop debug.hwui.renderer skiagl 2>/dev/null
setprop debug.choreographer.skipwarning 1 2>/dev/null
echo "[+] ARISE Game Hub Engine applied safely."
