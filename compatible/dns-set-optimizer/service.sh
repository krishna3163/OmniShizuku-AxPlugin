#!/system/bin/sh
STATE_DIR="/data/local/tmp/dns_set_optimizer"
BACKUP="$STATE_DIR/dns.bak"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP" ]; then
  echo "private_dns_mode=$(settings get global private_dns_mode 2>/dev/null)" > "$BACKUP"
  echo "private_dns_specifier=$(settings get global private_dns_specifier 2>/dev/null)" >> "$BACKUP"
fi

HOST="${1:-one.one.one.one}"
settings put global private_dns_mode hostname 2>/dev/null || true
settings put global private_dns_specifier "$HOST" 2>/dev/null || true
echo "$HOST" > "$STATE_DIR/current"
echo "DNS-Set Optimizer: Private DNS set to $HOST"
