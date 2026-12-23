#!/system/bin/sh
# OmniShizuku-compatible installer for Auto Performance v6.4.0
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " Auto Performance v6.4.0"
print_msg " OmniShizuku Compatible Edition"
print_msg "====================================="
print_msg "- Consolidated AUTO (5.6.0) + AUTO[v6.4.0] with integer versionCode=640"
print_msg "- Removed blocking getevent volume-key selectors"
print_msg "- Removed unsafe battery temp spoof & thermalservice override"
print_msg "- Removed destructive /data/data wipes & safety_center clear-data"
print_msg "- Ready. Toggle via action.sh or reset via uninstall.sh."
