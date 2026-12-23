#!/system/bin/sh
STATE_DIR="/data/local/tmp/dns_set_optimizer"
BACKUP="$STATE_DIR/dns.bak"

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
echo "DNS-Set Optimizer: original Private DNS restored."
