#!/system/bin/sh
STATE_FILE="/data/local/tmp/codm3_120hz.state"
BACKUP_FILE="/data/local/tmp/codm3_120hz.bak"

backup_once() {
  [ -f "$BACKUP_FILE" ] && return 0
  {
    echo "anim_w=$(settings get global window_animation_scale 2>/dev/null)"
    echo "anim_t=$(settings get global transition_animation_scale 2>/dev/null)"
    echo "anim_d=$(settings get global animator_duration_scale 2>/dev/null)"
    echo "hwui_hint=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
  } > "$BACKUP_FILE"
}

backup_once
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  if cmd package path "$pkg" >/dev/null 2>&1; then
    cmd game set --mode 2 --downscale 0.85 "$pkg" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$pkg" "mode=2,downscaleFactor=0.85,fps=120" >/dev/null 2>&1 || true
  fi
done
settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
setprop debug.hwui.use_hint_manager true >/dev/null 2>&1 || true
echo "enabled" > "$STATE_FILE"
echo "CODM3 120Hz: enabled safe CODM performance profile."
