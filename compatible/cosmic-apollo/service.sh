#!/system/bin/sh
STATE_FILE="/data/local/tmp/cosmic_apollo.state"
BACKUP_FILE="/data/local/tmp/cosmic_apollo.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "use_hint=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
    echo "adaptive_saver=$(cmd power get-adaptive-power-saver-enabled 2>/dev/null | tr -d '\r')"
  } > "$BACKUP_FILE"
fi
setprop debug.hwui.use_hint_manager true >/dev/null 2>&1 || true
SDK="$(getprop ro.build.version.sdk 2>/dev/null)"
if [ -n "$SDK" ] && [ "$SDK" -ge 34 ] 2>/dev/null; then
  cmd device_config override game android.os.adpf_hwui_gpu true >/dev/null 2>&1 || true
  cmd device_config override game android.os.adpf_prefer_power_efficiency false >/dev/null 2>&1 || true
fi
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
echo "enabled" > "$STATE_FILE"
echo "COSMIC Apollo: enabled safe ADPF & graphics hints."
