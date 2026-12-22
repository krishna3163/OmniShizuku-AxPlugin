#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

setprop debug.hwui.renderer skiagl 2>/dev/null
setprop debug.sf.hw 1 2>/dev/null
setprop debug.sf.latch_unsignaled 1 2>/dev/null
setprop debug.sf.disable_backpressure 1 2>/dev/null
setprop debug.egl.hw 1 2>/dev/null
setprop debug.performance.tuning 1 2>/dev/null
echo "[Android Source GL] Safe OpenGL/SurfaceFlinger hints applied."
