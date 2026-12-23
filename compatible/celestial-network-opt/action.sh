#!/system/bin/sh
# Toggle Celestial Network Opt (Safe Edition) on/off
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/celestial_network_opt"
STATE="disabled"
[ -f "$STATE_DIR/state" ] && STATE="$(cat "$STATE_DIR/state" 2>/dev/null)"

if [ "$STATE" = "enabled" ]; then
  sh "$MODDIR/uninstall.sh"
else
  sh "$MODDIR/service.sh"
fi
