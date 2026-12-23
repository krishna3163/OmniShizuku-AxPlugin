#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

setprop debug.egl.hw 1 2>/dev/null
setprop debug.sf.hw 1 2>/dev/null
setprop debug.sf.latch_unsignaled 1 2>/dev/null
setprop debug.performance.tuning 1 2>/dev/null
echo "[BetterFrameRate] Safe GPU/SurfaceFlinger hints applied."
