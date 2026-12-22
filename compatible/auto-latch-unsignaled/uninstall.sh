#!/system/bin/sh
setprop debug.sf.latch_unsignaled 0 2>/dev/null
setprop debug.sf.auto_latch_unsignaled 0 2>/dev/null
echo "[Auto-Latch] Disabled latch_unsignaled & auto_latch_unsignaled."
