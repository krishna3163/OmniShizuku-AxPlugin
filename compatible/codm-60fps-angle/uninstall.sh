#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm_60fps_angle.state"
BACKUP_FILE="/data/local/tmp/codm_60fps_angle.bak"
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  cmd game reset "$pkg" >/dev/null 2>&1 || true
  cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
done
if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  [ -z "$disable_default_fr" ] || [ "$disable_default_fr" = "null" ] && settings delete global disable_default_frame_rate_for_games >/dev/null 2>&1 || settings put global disable_default_frame_rate_for_games "$disable_default_fr" >/dev/null 2>&1 || true
  setprop debug.gr.numframebuffer "$numfb" >/dev/null 2>&1 || true
  rm -f "$BACKUP_FILE"
fi
rm -f "$STATE_FILE"
echo "CODM 60FPS ANGLE: uninstalled and restored."
