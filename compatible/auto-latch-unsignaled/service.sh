#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

setprop debug.sf.latch_unsignaled 1 2>/dev/null
setprop debug.sf.auto_latch_unsignaled 1 2>/dev/null
echo "[Auto-Latch] Enabled latch_unsignaled & auto_latch_unsignaled."
