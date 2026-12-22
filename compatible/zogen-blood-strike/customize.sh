#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " ZOGEN Blood Strike v1.0 (Compat)"
print_msg "====================================="
print_msg "- ASCII id & integer versionCode=1"
print_msg "- Removed critical full device_config wipe from uninstall.sh"
print_msg "- Removed invalid adb shell prefix & root-only CPU online writes"
