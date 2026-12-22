#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

cmd power set-adaptive-power-saver-enabled false 2>/dev/null
cmd power set-fixed-performance-mode-enabled true 2>/dev/null
cmd display set-match-content-frame-rate-pref 2 2>/dev/null
setprop debug.performance.tuning 1 2>/dev/null
setprop debug.sf.hw 1 2>/dev/null
echo "[Beast Mode] Safe performance mode enabled."
