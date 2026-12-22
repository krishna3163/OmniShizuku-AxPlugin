#!/system/bin/sh
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/ex_simple_perf"
MODE="normal"
[ -f "$STATE_DIR/mode" ] && MODE="$(cat "$STATE_DIR/mode" 2>/dev/null)"

if [ "$MODE" = "perf" ]; then
  sh "$MODDIR/uninstall.sh"
else
  sh "$MODDIR/service.sh"
fi
