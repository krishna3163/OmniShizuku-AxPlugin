#!/system/bin/sh
# OmniShizuku-compatible installer for ARISE System VIP Engine v3.0
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " ARISE SYSTEM VIP ENGINE v3.0"
print_msg " OmniShizuku Compatible Edition"
print_msg "====================================="
print_msg "- Flattened archive layout & renamed service.sh"
print_msg "- Removed Google Play Services permission revoke & appops touch"
print_msg "- Removed root-only sysfs/drop_caches writes"
print_msg "- Ready. Run action.sh to view status or uninstall.sh to reset."
