#!/system/bin/sh
STATE_DIR="/data/local/tmp/dexfusion_engine"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_DC="$STATE_DIR/dc.bak"
BACKUP_SET="$STATE_DIR/settings.bak"

if [ -f "$BACKUP_PROPS" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    setprop "$key" "$val" 2>/dev/null || true
  done < "$BACKUP_PROPS"
fi

if [ -f "$BACKUP_DC" ]; then
  while IFS='=' read -r ns_key val; do
    [ -z "$ns_key" ] && continue
    ns="${ns_key%%/*}"
    key="${ns_key#*/}"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      cmd device_config delete "$ns" "$key" 2>/dev/null || true
    else
      cmd device_config put "$ns" "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP_DC"
fi

if [ -f "$BACKUP_SET" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      settings delete global "$key" 2>/dev/null || true
    else
      settings put global "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP_SET"
fi

rm -rf "$STATE_DIR"
echo "DexFusion Engine (Safe Edition) reverted."
