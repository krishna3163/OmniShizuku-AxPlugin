#!/system/bin/sh
cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd power set-adaptive-power-saver-enabled true 2>/dev/null
cmd display set-match-content-frame-rate-pref 0 2>/dev/null
setprop debug.performance.tuning 0 2>/dev/null
echo "[Beast Mode] Defaults restored safely."
