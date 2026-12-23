#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
BACKUP="$MODDIR/.dns_backup"
[ -f "$FLAG" ] && exit 0

if [ ! -f "$BACKUP" ]; then
  OLD_MODE=$(settings get global private_dns_mode 2>/dev/null)
  OLD_HOST=$(settings get global private_dns_specifier 2>/dev/null)
  echo "MODE=$OLD_MODE" > "$BACKUP"
  echo "HOST=$OLD_HOST" >> "$BACKUP"
fi

settings put global private_dns_mode hostname 2>/dev/null
settings put global private_dns_specifier dns.adguard-dns.com 2>/dev/null
echo "[AdShield Pro] Private DNS active (dns.adguard-dns.com)."
