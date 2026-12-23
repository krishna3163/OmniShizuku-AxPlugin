#!/system/bin/sh
STATE_DIR="/data/local/tmp/dexfusion_engine"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_DC="$STATE_DIR/dc.bak"
BACKUP_SET="$STATE_DIR/settings.bak"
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

save_dc() {
  ns="$1"; key="$2"
  if [ ! -f "$BACKUP_DC" ] || ! grep -q "^${ns}/${key}=" "$BACKUP_DC" 2>/dev/null; then
    echo "${ns}/${key}=$(cmd device_config get "$ns" "$key" 2>/dev/null)" >> "$BACKUP_DC"
  fi
}

apply_dc() {
  save_dc "$1" "$2"
  cmd device_config put "$1" "$2" "$3" 2>/dev/null || true
}

if [ ! -f "$BACKUP_SET" ]; then
  echo "dexopt_enabled=$(settings get global dexopt_enabled 2>/dev/null)" > "$BACKUP_SET"
fi

settings put global dexopt_enabled 1 2>/dev/null || true
apply_dc runtime force_disable_pr_dexopt false
apply_dc art_cloud com.android.art.flags.dexopt_secondary_isa_only_when_needed true
apply_prop debug.usejit true

echo "enabled" > "$STATE_DIR/state"
echo "DexFusion Engine (Safe Edition) enabled."
