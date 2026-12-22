#!/system/bin/sh
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/dexfusion_engine"
STATE="disabled"
[ -f "$STATE_DIR/state" ] && STATE="$(cat "$STATE_DIR/state" 2>/dev/null)"

if [ "$STATE" = "enabled" ]; then
  sh "$MODDIR/uninstall.sh"
else
  sh "$MODDIR/service.sh"
fi
