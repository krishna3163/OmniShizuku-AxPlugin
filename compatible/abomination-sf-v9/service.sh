#!/system/bin/sh
# SurfaceFlinger V9 - Uses awk instead of bc (missing on most stock Android ROMs)

fps="$(dumpsys display 2>/dev/null | grep -Eo 'fps=[0-9]+' | cut -f2 -d= | sort -n | tail -n1)"
[ -z "$fps" ] || [ "$fps" -lt 30 ] 2>/dev/null && fps=60

vsync_ns="$(awk -v f="$fps" 'BEGIN { printf "%.0f", 1000000000 / f }')"
c_early="$(awk -v b="$vsync_ns" 'BEGIN { printf "%.0f", b * 1.22 + 1 }')"
c_late="$(awk -v b="$vsync_ns" 'BEGIN { printf "%.0f", b * 0.22 }')"
d_early="$(awk -v b="$vsync_ns" 'BEGIN { printf "%.0f", b * 1.18 + 1 }')"
d_late="$(awk -v b="$vsync_ns" 'BEGIN { printf "%.0f", b * 0.20 }')"

setprop debug.sf.early.app.duration "$c_early" 2>/dev/null
setprop debug.sf.earlyGl.app.duration "$c_early" 2>/dev/null
setprop debug.sf.late.app.duration "$c_late" 2>/dev/null
setprop debug.sf.early.sf.duration "$d_early" 2>/dev/null
setprop debug.sf.earlyGl.sf.duration "$d_early" 2>/dev/null
setprop debug.sf.late.sf.duration "$d_late" 2>/dev/null

echo "[+] SurfaceFlinger V9 calculated for ${fps}Hz (vsync=${vsync_ns}ns)."
