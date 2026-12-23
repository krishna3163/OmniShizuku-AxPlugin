#!/system/bin/sh
# Restore backed-up props and settings
STATE_DIR="/data/local/tmp/coreshift_gameshell"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_SETTINGS="$STATE_DIR/settings.bak"

if [ -f "$BACKUP_PROPS" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    setprop "$key" "$val" 2>/dev/null || true
  done < "$BACKUP_PROPS"
fi

if [ -f "$BACKUP_SETTINGS" ]; then
  while IFS='=' read -r ns_key val; do
    [ -z "$ns_key" ] && continue
    ns="${ns_key%%/*}"
    key="${ns_key#*/}"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      settings delete "$ns" "$key" 2>/dev/null || true
    else
      settings put "$ns" "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP_SETTINGS"
fi

cmd power set-adaptive-power-saver-enabled true 2>/dev/null || true
rm -rf "$STATE_DIR"
echo "CoreShift GameShell (Safe Edition): Normal Mode restored."
