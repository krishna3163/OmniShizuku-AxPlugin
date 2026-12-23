#!/system/bin/sh
STATE_FILE="/data/local/tmp/celestial_game_opt.state"
BACKUP_FILE="/data/local/tmp/celestial_game_opt.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "game_fr_disabled=$(getprop debug.graphics.game_default_frame_rate.disabled 2>/dev/null)"
    echo "hwui_hint=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
  } > "$BACKUP_FILE"
fi
setprop debug.graphics.game_default_frame_rate.disabled 1 >/dev/null 2>&1 || true
setprop debug.hwui.use_hint_manager true >/dev/null 2>&1 || true
SDK="$(getprop ro.build.version.sdk 2>/dev/null)"
if [ -n "$SDK" ] && [ "$SDK" -ge 34 ] 2>/dev/null; then
  cmd device_config override game android.os.adpf_prefer_power_efficiency false >/dev/null 2>&1 || true
  cmd device_config override game android.os.adpf_hwui_gpu true >/dev/null 2>&1 || true
  cmd device_config override game android.os.adpf_obtainview_boost true >/dev/null 2>&1 || true
  cmd device_config override game android.os.adpf_measure_during_input_event_boost true >/dev/null 2>&1 || true
fi
echo "enabled" > "$STATE_FILE"
echo "Celestial-Game-Opt: enabled safe ADPF & game frame-rate hints."
