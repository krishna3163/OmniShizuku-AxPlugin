#!/system/bin/sh
# Targeted rollback only (replaces upstream global device_config wipe)
STATE_DIR="/data/local/tmp/clynkx_immune"
BACKUP="$STATE_DIR/dc.bak"

if [ -f "$BACKUP" ]; then
  while IFS='=' read -r ns_key val; do
    [ -z "$ns_key" ] && continue
    ns="${ns_key%%/*}"
    key="${ns_key#*/}"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      cmd device_config delete "$ns" "$key" 2>/dev/null || true
    else
      cmd device_config put "$ns" "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP"
fi

rm -rf "$STATE_DIR"
echo "ClynkxImmune (Safe Telemetry-Lite) reverted."
