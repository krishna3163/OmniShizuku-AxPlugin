#!/system/bin/sh
STATE_FILE="/data/local/tmp/celestial_game_opt.state"
BACKUP_FILE="/data/local/tmp/celestial_game_opt.bak"
MODDIR="${0%/*}"
CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  for flag in android.os.adpf_prefer_power_efficiency android.os.adpf_hwui_gpu android.os.adpf_obtainview_boost android.os.adpf_measure_during_input_event_boost; do
    cmd device_config clear_override game "$flag" >/dev/null 2>&1 || true
  done
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.graphics.game_default_frame_rate.disabled "$game_fr_disabled" >/dev/null 2>&1 || true
    setprop debug.hwui.use_hint_manager "$hwui_hint" >/dev/null 2>&1 || true
  fi
  echo "disabled" > "$STATE_FILE"
  echo "Celestial-Game-Opt: disabled and restored."
else
  sh "$MODDIR/service.sh"
fi
