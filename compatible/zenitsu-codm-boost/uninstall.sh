#!/system/bin/sh
STATE_FILE="/data/local/tmp/zenitsu_codm_boost.state"
BACKUP_FILE="/data/local/tmp/zenitsu_codm_boost.bak"
restore_val() {
  [ -z "$2" ] || [ "$2" = "null" ] && settings delete global "$1" >/dev/null 2>&1 || settings put global "$1" "$2" >/dev/null 2>&1 || true
}
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  cmd game reset "$pkg" >/dev/null 2>&1 || true
done
if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  restore_val window_animation_scale "$anim_w"
  restore_val transition_animation_scale "$anim_t"
  restore_val animator_duration_scale "$anim_d"
  setprop debug.hwui.renderer "$hwui" >/dev/null 2>&1 || true
  setprop debug.renderengine.backend "$re" >/dev/null 2>&1 || true
  rm -f "$BACKUP_FILE"
fi
rm -f "$STATE_FILE"
echo "ZENITSU CODM Boost: uninstalled and restored safely (no device_config wipe)."
