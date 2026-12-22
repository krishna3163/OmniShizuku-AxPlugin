#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
setprop debug.egl.hw 1 2>/dev/null
setprop debug.sf.hw 1 2>/dev/null
setprop debug.sf.multithreaded_present 1 2>/dev/null
setprop debug.sf.enable_adpf_cpu_hint true 2>/dev/null
setprop debug.hwui.use_hint_manager true 2>/dev/null

cmd power set-adaptive-power-saver-enabled false 2>/dev/null
cmd power set-fixed-performance-mode-enabled true 2>/dev/null
echo "[Bnoop Boost] Safe ADPF & SurfaceFlinger hints applied."
