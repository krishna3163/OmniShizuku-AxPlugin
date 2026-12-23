#!/system/bin/sh
wm size reset 2>/dev/null || true
wm density reset 2>/dev/null || true
rm -rf /data/local/tmp/winscale_compat 2>/dev/null || true
