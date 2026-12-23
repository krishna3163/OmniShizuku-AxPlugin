#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "AxAdaptiveGaming v1.0 (Compat)"
print_msg "- Added integer versionCode=1 & uninstall.sh"
print_msg "- Removed cross-app /sdcard/Android/data cache wipe"
print_msg "- Replaced 5s infinite polling loop with on-demand action.sh"
