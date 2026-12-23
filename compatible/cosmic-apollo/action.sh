#!/system/bin/sh
STATE_FILE="/data/local/tmp/cosmic_apollo.state"
BACKUP_FILE="/data/local/tmp/cosmic_apollo.bak"
MODDIR="${0%/*}"
CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  cmd device_config clear_override game android.os.adpf_hwui_gpu >/dev/null 2>&1 || true
  cmd device_config clear_override game android.os.adpf_prefer_power_efficiency >/dev/null 2>&1 || true
  if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.hwui.use_hint_manager "$use_hint" >/dev/null 2>&1 || true
    if [ "$adaptive_saver" = "true" ] || [ "$adaptive_saver" = "false" ]; then
      cmd power set-adaptive-power-saver-enabled "$adaptive_saver" >/dev/null 2>&1 || true
    fi
  fi
  echo "disabled" > "$STATE_FILE"
  echo "COSMIC Apollo: disabled and restored."
else
  sh "$MODDIR/service.sh"
fi
