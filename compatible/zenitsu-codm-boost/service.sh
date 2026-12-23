#!/system/bin/sh
STATE_FILE="/data/local/tmp/zenitsu_codm_boost.state"
BACKUP_FILE="/data/local/tmp/zenitsu_codm_boost.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "anim_w=$(settings get global window_animation_scale 2>/dev/null)"
    echo "anim_t=$(settings get global transition_animation_scale 2>/dev/null)"
    echo "anim_d=$(settings get global animator_duration_scale 2>/dev/null)"
    echo "hwui=$(getprop debug.hwui.renderer 2>/dev/null)"
    echo "re=$(getprop debug.renderengine.backend 2>/dev/null)"
  } > "$BACKUP_FILE"
fi
settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
setprop debug.hwui.renderer skiavk >/dev/null 2>&1 || true
setprop debug.renderengine.backend skiavk >/dev/null 2>&1 || true
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  if cmd package path "$pkg" >/dev/null 2>&1; then
    cmd game set --mode 2 --downscale 0.85 "$pkg" >/dev/null 2>&1 || true
  fi
done
echo "enabled" > "$STATE_FILE"
echo "ZENITSU CODM Boost: enabled."
