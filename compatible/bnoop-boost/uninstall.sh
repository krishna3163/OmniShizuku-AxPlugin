#!/system/bin/sh
setprop debug.sf.use_frame_rate_priority 0 2>/dev/null
setprop debug.sf.multithreaded_present 0 2>/dev/null
setprop debug.sf.enable_adpf_cpu_hint false 2>/dev/null
setprop debug.hwui.use_hint_manager false 2>/dev/null

cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd power set-adaptive-power-saver-enabled true 2>/dev/null
echo "[Bnoop Boost] Defaults restored cleanly."
