#!/system/bin/sh
# Clean rollback of backed-up properties and device_config flags
STATE_DIR="/data/local/tmp/celestial_render_flowx"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_DC="$STATE_DIR/device_config.bak"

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

rm -rf "$STATE_DIR"
echo "Celestial Render FlowX (Safe Edition) reverted."
