#!/system/bin/sh
STATE_DIR="/data/local/tmp/cpu_boost"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_SETTINGS="$STATE_DIR/settings.bak"
mkdir -p "$STATE_DIR"

save_prop() {
  key="$1"
  if [ ! -f "$BACKUP_PROPS" ] || ! grep -q "^${key}=" "$BACKUP_PROPS" 2>/dev/null; then
    echo "${key}=$(getprop "$key" 2>/dev/null)" >> "$BACKUP_PROPS"
  fi
}

apply_prop() {
  save_prop "$1"
  setprop "$1" "$2" 2>/dev/null || true
}

save_setting() {
  key="$1"
  if [ ! -f "$BACKUP_SETTINGS" ] || ! grep -q "^${key}=" "$BACKUP_SETTINGS" 2>/dev/null; then
    echo "${key}=$(settings get global "$key" 2>/dev/null)" >> "$BACKUP_SETTINGS"
  fi
}

apply_setting() {
  save_setting "$1"
  settings put global "$1" "$2" 2>/dev/null || true
}

apply_prop debug.hwui.use_hint_manager true
apply_prop debug.sf.enable_adpf_cpu_hint true
apply_setting low_power 0
apply_setting adaptive_battery_management_enabled 0
cmd power set-mode 0 2>/dev/null || true

echo "enabled" > "$STATE_DIR/state"
echo "CpuBoost (Safe Edition) enabled."
