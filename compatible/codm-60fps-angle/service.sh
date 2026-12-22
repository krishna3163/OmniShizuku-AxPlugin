#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm_60fps_angle.state"
BACKUP_FILE="/data/local/tmp/codm_60fps_angle.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "disable_default_fr=$(settings get global disable_default_frame_rate_for_games 2>/dev/null)"
    echo "numfb=$(getprop debug.gr.numframebuffer 2>/dev/null)"
  } > "$BACKUP_FILE"
fi
settings put global disable_default_frame_rate_for_games 1 >/dev/null 2>&1 || true
setprop debug.gr.numframebuffer 3 >/dev/null 2>&1 || true
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  if cmd package path "$pkg" >/dev/null 2>&1; then
    cmd game set --mode 2 "$pkg" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$pkg" "mode=2,fps=60,useAngle=true" >/dev/null 2>&1 || true
  fi
done
echo "enabled" > "$STATE_FILE"
echo "CODM 60FPS ANGLE: enabled."
