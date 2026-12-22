#!/system/bin/sh
echo "=== SurfaceFlinger V9 Current Timing ==="
for p in \
    debug.sf.early.app.duration \
    debug.sf.earlyGl.app.duration \
    debug.sf.late.app.duration \
    debug.sf.early.sf.duration \
    debug.sf.earlyGl.sf.duration \
    debug.sf.late.sf.duration; do
    echo "$p = $(getprop "$p" 2>/dev/null)"
done
