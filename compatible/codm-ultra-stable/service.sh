#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm_ultra_stable.state"
BACKUP_FILE="/data/local/tmp/codm_ultra_stable.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "anim_w=$(settings get global window_animation_scale 2>/dev/null)"
    echo "anim_t=$(settings get global transition_animation_scale 2>/dev/null)"
    echo "anim_d=$(settings get global animator_duration_scale 2>/dev/null)"
  } > "$BACKUP_FILE"
fi
settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
echo "enabled" > "$STATE_FILE"
echo "CODM Ultra Stable BR: enabled 0.5x animation scale."
