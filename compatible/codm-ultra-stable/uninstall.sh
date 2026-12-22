#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm_ultra_stable.state"
BACKUP_FILE="/data/local/tmp/codm_ultra_stable.bak"
restore_val() {
  [ -z "$2" ] || [ "$2" = "null" ] && settings delete global "$1" >/dev/null 2>&1 || settings put global "$1" "$2" >/dev/null 2>&1 || true
}
if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  restore_val window_animation_scale "$anim_w"
  restore_val transition_animation_scale "$anim_t"
  restore_val animator_duration_scale "$anim_d"
  rm -f "$BACKUP_FILE"
fi
rm -f "$STATE_FILE"
echo "CODM Ultra Stable BR: uninstalled and restored."
