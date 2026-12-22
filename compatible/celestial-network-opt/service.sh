#!/system/bin/sh
# Celestial Network Opt (Safe Edition) - OmniShizuku / Shizuku compatible
STATE_DIR="/data/local/tmp/celestial_network_opt"
BACKUP="$STATE_DIR/settings.bak"
mkdir -p "$STATE_DIR"

save_global() {
  key="$1"
  if [ ! -f "$BACKUP" ] || ! grep -q "^${key}=" "$BACKUP" 2>/dev/null; then
    val="$(settings get global "$key" 2>/dev/null)"
    echo "${key}=${val}" >> "$BACKUP"
  fi
}

apply_global() {
  key="$1"
  val="$2"
  save_global "$key"
  settings put global "$key" "$val" 2>/dev/null || true
}

apply_global private_dns_mode hostname
apply_global private_dns_specifier 1dot1dot1dot1.cloudflare-dns.com
apply_global ble_scan_always_enabled 0
apply_global wifi_scan_always_enabled 0
apply_global wifi_verbose_logging_enabled 0
apply_global wifi_networks_available_notification_on 0
apply_global tether_offload_disabled 0

cmd wifi set-verbose-logging disabled -l 0 2>/dev/null || true
echo "enabled" > "$STATE_DIR/state"
echo "Celestial Network Opt (Safe Edition) applied."
