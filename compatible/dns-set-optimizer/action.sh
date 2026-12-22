#!/system/bin/sh
# Cycle through verified DNS-over-TLS providers: Cloudflare -> Google -> Quad9 -> AdGuard -> Restore
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/dns_set_optimizer"
CUR=""
[ -f "$STATE_DIR/current" ] && CUR="$(cat "$STATE_DIR/current" 2>/dev/null)"

case "$CUR" in
  "one.one.one.one") sh "$MODDIR/service.sh" "dns.google" ;;
  "dns.google")      sh "$MODDIR/service.sh" "dns.quad9.net" ;;
  "dns.quad9.net")   sh "$MODDIR/service.sh" "dns.adguard.com" ;;
  "dns.adguard.com") sh "$MODDIR/uninstall.sh" ;;
  *)                 sh "$MODDIR/service.sh" "one.one.one.one" ;;
esac
