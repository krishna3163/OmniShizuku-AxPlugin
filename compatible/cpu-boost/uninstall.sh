#!/system/bin/sh
STATE_DIR="/data/local/tmp/cpu_boost"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_SETTINGS="$STATE_DIR/settings.bak"

if [ -f "$BACKUP_PROPS" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    setprop "$key" "$val" 2>/dev/null || true
  done < "$BACKUP_PROPS"
fi

if [ -f "$BACKUP_SETTINGS" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      settings delete global "$key" 2>/dev/null || true
    else
      settings put global "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP_SETTINGS"
fi

rm -rf "$STATE_DIR"
echo "CpuBoost (Safe Edition) reverted."
