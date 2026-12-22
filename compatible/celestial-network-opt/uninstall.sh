#!/system/bin/sh
# Cleanly restore backed-up global network settings
STATE_DIR="/data/local/tmp/celestial_network_opt"
BACKUP="$STATE_DIR/settings.bak"

if [ -f "$BACKUP" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    if [ -z "$val" ] || [ "$val" = "null" ]; then
      settings delete global "$key" 2>/dev/null || true
    else
      settings put global "$key" "$val" 2>/dev/null || true
    fi
  done < "$BACKUP"
fi

rm -rf "$STATE_DIR"
echo "Celestial Network Opt (Safe Edition) reverted."
