#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_netguard_x"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
DNS_HOST="dns.adguard.com"
mkdir -p "$STATE_DIR"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "on" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        restore_setting global private_dns_mode "$OLD_DNS_MODE"
        restore_setting global private_dns_specifier "$OLD_DNS_HOST"
    else
        settings put global private_dns_mode opportunistic >/dev/null 2>&1 || true
        settings delete global private_dns_specifier >/dev/null 2>&1 || true
    fi
    echo "off" > "$MODE_FILE"
    echo "[NetGuard X Safe] Restored original Private DNS settings."
else
    if [ ! -f "$BACKUP_FILE" ]; then
        {
            echo "OLD_DNS_MODE=$(settings get global private_dns_mode 2>/dev/null)"
            echo "OLD_DNS_HOST=$(settings get global private_dns_specifier 2>/dev/null)"
        } > "$BACKUP_FILE"
    fi
    settings put global private_dns_mode hostname >/dev/null 2>&1 || true
    settings put global private_dns_specifier "$DNS_HOST" >/dev/null 2>&1 || true
    echo "on" > "$MODE_FILE"
    echo "[NetGuard X Safe] Enabled Private DNS: $DNS_HOST (DoT)."
fi
