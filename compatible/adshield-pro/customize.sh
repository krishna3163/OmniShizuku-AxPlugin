#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " AdShield Pro v5.3 (Compat)"
print_msg "====================================="
print_msg "- Consolidated v1.0, v5.1 & v5.3"
print_msg "- Removed broken 4-byte .jpg banner"
print_msg "- Wired real Private DNS (DoT) backup, toggle & restore"
print_msg "- Provider: dns.adguard-dns.com"
