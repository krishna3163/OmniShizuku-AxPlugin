#!/system/bin/sh
# Toggle between Game Mode and restored Normal Mode
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/coreshift_gameshell"
MODE="normal"
[ -f "$STATE_DIR/mode" ] && MODE="$(cat "$STATE_DIR/mode" 2>/dev/null)"

if [ "$MODE" = "game" ]; then
  sh "$MODDIR/uninstall.sh"
else
  sh "$MODDIR/service.sh"
fi
