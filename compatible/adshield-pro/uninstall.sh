#!/system/bin/sh
MODDIR=${0%/*}
BACKUP="$MODDIR/.dns_backup"

if [ -f "$BACKUP" ]; then
  OLD_MODE=$(awk -F= '/^MODE=/ {print $2}' "$BACKUP")
  OLD_HOST=$(awk -F= '/^HOST=/ {print $2}' "$BACKUP")
  if [ -n "$OLD_MODE" ] && [ "$OLD_MODE" != "null" ]; then
    settings put global private_dns_mode "$OLD_MODE" 2>/dev/null
  else
    settings put global private_dns_mode opportunistic 2>/dev/null
  fi
  if [ -n "$OLD_HOST" ] && [ "$OLD_HOST" != "null" ]; then
    settings put global private_dns_specifier "$OLD_HOST" 2>/dev/null
  else
    settings delete global private_dns_specifier 2>/dev/null
  fi
  rm -f "$BACKUP"
else
  settings put global private_dns_mode opportunistic 2>/dev/null
  settings delete global private_dns_specifier 2>/dev/null
fi

echo "[AdShield Pro] Previous Private DNS settings restored."
