#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm_ultra_stable.state"
BACKUP_FILE="/data/local/tmp/codm_ultra_stable.bak"
MODDIR="${0%/*}"
restore_val() {
  [ -z "$2" ] || [ "$2" = "null" ] && settings delete global "$1" >/dev/null 2>&1 || settings put global "$1" "$2" >/dev/null 2>&1 || true
}
CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_val window_animation_scale "$anim_w"
    restore_val transition_animation_scale "$anim_t"
    restore_val animator_duration_scale "$anim_d"
  else
    settings put global window_animation_scale 1 >/dev/null 2>&1 || true
    settings put global transition_animation_scale 1 >/dev/null 2>&1 || true
    settings put global animator_duration_scale 1 >/dev/null 2>&1 || true
  fi
  echo "disabled" > "$STATE_FILE"
  echo "CODM Ultra Stable BR: restored animation scales."
else
  sh "$MODDIR/service.sh"
fi
