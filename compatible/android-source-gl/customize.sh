#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Android Source GL v1.0 (Compat)"
print_msg "- Fixed ID spaces & added integer versionCode=1"
print_msg "- Kept VSync & thermal protection intact"
print_msg "- Replaced broken reset_device_config with clean rollback"
