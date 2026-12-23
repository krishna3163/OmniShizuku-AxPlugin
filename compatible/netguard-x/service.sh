#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_netguard_x"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
DNS_HOST="dns.adguard.com"
mkdir -p "$STATE_DIR"

API="$(getprop ro.build.version.sdk 2>/dev/null)"
case "$API" in
    ''|*[!0-9]*) API=0 ;;
esac
if [ "$API" -gt 0 ] && [ "$API" -lt 28 ]; then
    echo "[NetGuard X Safe] Private DNS (DoT) requires Android 9 (API 28) or higher."
    exit 1
fi

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "OLD_DNS_MODE=$(settings get global private_dns_mode 2>/dev/null)"
        echo "OLD_DNS_HOST=$(settings get global private_dns_specifier 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

settings put global private_dns_mode hostname >/dev/null 2>&1 || true
settings put global private_dns_specifier "$DNS_HOST" >/dev/null 2>&1 || true

MODE="$(settings get global private_dns_mode 2>/dev/null)"
HOST="$(settings get global private_dns_specifier 2>/dev/null)"
if [ "$MODE" = "hostname" ] && [ "$HOST" = "$DNS_HOST" ]; then
    echo "on" > "$MODE_FILE"
    echo "[NetGuard X Safe] Enabled Private DNS: $DNS_HOST (DoT)."
else
    echo "[NetGuard X Safe] Failed to apply Private DNS settings (check WRITE_SECURE_SETTINGS)."
fi
