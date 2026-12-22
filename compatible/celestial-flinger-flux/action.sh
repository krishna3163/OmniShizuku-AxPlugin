#!/system/bin/sh
surface="$(dumpsys SurfaceFlinger 2>/dev/null)"
ft="$(dumpsys SurfaceFlinger --latency 2>/dev/null | head -n1 | tr -cd '0-9')"
if [ -n "$ft" ] && [ "$ft" -gt 0 ] 2>/dev/null; then
  fps="$(awk -v ft="$ft" 'BEGIN { v = int(1000000000 / ft + 0.5); if (v < 30 || v > 240) print "N/A"; else print v }')"
else
  fps="N/A"
fi
missed="$(echo "$surface" | grep -m1 "Total missed frame count" | awk '{print $5}')"
echo "=== SurfaceFlinger Info (Read-Only) ==="
echo " Refresh Rate       : ${fps} Hz"
echo " VSYNC Frame Time   : ${ft:-N/A} ns"
echo " Missed Frame Count : ${missed:-N/A}"
echo " multithreaded      : $(getprop debug.sf.multithreaded_present 2>/dev/null)"
echo " frame_rate_prio    : $(getprop debug.sf.use_frame_rate_priority 2>/dev/null)"
echo "======================================="
