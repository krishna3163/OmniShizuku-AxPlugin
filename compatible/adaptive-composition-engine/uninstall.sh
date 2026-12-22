#!/system/bin/sh
setprop debug.hwc.force_gpu 0 2>/dev/null
setprop debug.hwc.otf 0 2>/dev/null
setprop debug.sf.disable_backpressure 0 2>/dev/null
setprop debug.sf.enable_hwc_vds 0 2>/dev/null
setprop debug.sf.gpu_comp_tiling 0 2>/dev/null
echo "[Render-Composer] Defaults restored."
