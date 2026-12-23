#!/system/bin/sh
STATE_DIR="/data/local/tmp/codm_booster_light"
BACKUP_FILE="$STATE_DIR/backup.env"
PKG="com.garena.game.codm"

get_backup() {
  if [ -f "$BACKUP_FILE" ]; then
    grep "^${1}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-
  fi
}

if [ -f "$BACKUP_FILE" ]; then
  for k in disable_window_blurs window_animation_scale transition_animation_scale animator_duration_scale; do
    orig=$(get_backup "$k")
    if [ -n "$orig" ] && [ "$orig" != "null" ]; then
      settings put global "$k" "$orig" 2>/dev/null || true
    else
      settings delete global "$k" 2>/dev/null || true
    fi
  done
  orig_go=$(get_backup "game_overlay")
  if [ -n "$orig_go" ] && [ "$orig_go" != "null" ]; then
    cmd device_config put game_overlay "$PKG" "$orig_go" 2>/dev/null || true
  else
    cmd device_config delete game_overlay "$PKG" 2>/dev/null || true
  fi
fi

rm -rf "$STATE_DIR" 2>/dev/null || true
EOF
