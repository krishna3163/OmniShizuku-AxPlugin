#!/system/bin/sh
settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null

setprop debug.hwui.renderer "" 2>/dev/null
setprop debug.renderengine.backend "" 2>/dev/null
setprop debug.sf.latch_unsignaled 0 2>/dev/null
setprop debug.sf.use_frame_rate_priority 0 2>/dev/null
setprop debug.hwui.skip_empty_damage false 2>/dev/null
echo "[Akuri Booster] Defaults restored."
