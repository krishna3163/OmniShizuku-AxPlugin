#!/system/bin/sh
setprop debug.hwui.renderer "" 2>/dev/null
setprop debug.sf.hw 0 2>/dev/null
setprop debug.sf.latch_unsignaled 0 2>/dev/null
setprop debug.sf.disable_backpressure 0 2>/dev/null
setprop debug.egl.hw 0 2>/dev/null
setprop debug.performance.tuning 0 2>/dev/null
echo "[Android Source GL] Defaults restored."
