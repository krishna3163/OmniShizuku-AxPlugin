#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

settings put global window_animation_scale 0.75 2>/dev/null
settings put global transition_animation_scale 0.75 2>/dev/null
settings put global animator_duration_scale 0.75 2>/dev/null

setprop debug.hwui.renderer skiavk 2>/dev/null
setprop debug.renderengine.backend threaded 2>/dev/null
setprop debug.sf.latch_unsignaled 1 2>/dev/null
setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
setprop debug.hwui.skip_empty_damage true 2>/dev/null
echo "[Akuri Booster] Smooth 0.75x animations & render hints applied."
