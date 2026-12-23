#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

setprop debug.hwc.force_gpu 1 2>/dev/null
setprop debug.hwc.otf 1 2>/dev/null
setprop debug.sf.disable_backpressure 1 2>/dev/null
setprop debug.sf.enable_hwc_vds 1 2>/dev/null
setprop debug.sf.gpu_comp_tiling 1 2>/dev/null
echo "[Render-Composer] Safe HWC composition tweaks applied."
