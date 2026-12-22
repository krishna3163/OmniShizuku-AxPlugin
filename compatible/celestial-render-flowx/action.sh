#!/system/bin/sh
# Read-only status & safe rendering summary (replaces upstream donation redirect)
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/celestial_render_flowx"
STATE="not applied"
[ -f "$STATE_DIR/state" ] && STATE="$(cat "$STATE_DIR/state" 2>/dev/null)"

echo "=== Celestial Render FlowX (Safe Edition) ==="
echo "Status : $STATE"
echo "SDK    : $(getprop ro.build.version.sdk 2>/dev/null)"
echo "ADPF   : sf=$(getprop debug.sf.enable_adpf_cpu_hint 2>/dev/null) fwk=$(getprop debug.fwk.enable_adpf_cpu_hint 2>/dev/null)"
echo "HWUI   : buffer_age=$(getprop debug.hwui.use_buffer_age 2>/dev/null) partial=$(getprop debug.hwui.use_partial_updates 2>/dev/null)"
if [ "$(getprop ro.build.version.sdk 2>/dev/null)" -ge 34 ] 2>/dev/null; then
  echo "SF14+  : graphite=$(cmd device_config get core_graphics com.android.graphics.surfaceflinger.flags.graphite_renderengine 2>/dev/null)"
  echo "SF14+  : multithreaded=$(cmd device_config get core_graphics com.android.graphics.surfaceflinger.flags.multithreaded_present 2>/dev/null)"
fi
echo ""
echo "Active frame rate:"
dumpsys SurfaceFlinger 2>/dev/null | awk '/refresh-rate/{print; exit}' || true
