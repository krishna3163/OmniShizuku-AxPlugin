#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_netguard_x"
BACKUP_FILE="$STATE_DIR/backup.env"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_setting global private_dns_mode "$OLD_DNS_MODE"
    restore_setting global private_dns_specifier "$OLD_DNS_HOST"
else
    settings put global private_dns_mode opportunistic >/dev/null 2>&1 || true
    settings delete global private_dns_specifier >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[NetGuard X Safe] Restored original Private DNS settings."
