#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm3_120hz.state"
BACKUP_FILE="/data/local/tmp/codm3_120hz.bak"
MODDIR="${0%/*}"

restore_val() {
  ns="$1"; key="$2"; val="$3"
  [ -z "$val" ] || [ "$val" = "null" ] && settings delete "$ns" "$key" >/dev/null 2>&1 || settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
}

CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
    cmd game reset "$pkg" >/dev/null 2>&1 || true
    cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
  done
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_val global window_animation_scale "$anim_w"
    restore_val global transition_animation_scale "$anim_t"
    restore_val global animator_duration_scale "$anim_d"
    setprop debug.hwui.use_hint_manager "$hwui_hint" >/dev/null 2>&1 || true
  fi
  echo "disabled" > "$STATE_FILE"
  echo "CODM3 120Hz: disabled and restored."
else
  sh "$MODDIR/service.sh"
fi
