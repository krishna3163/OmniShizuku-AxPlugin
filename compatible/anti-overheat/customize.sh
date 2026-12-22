#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Anti Overheat v1.0 (Compat)"
print_msg "- Fixed ID spaces & float versionCode (1.0 -> 1)"
print_msg "- Removed thermal override & heat-inducing 120Hz lock"
print_msg "- Uninstall deletes overrides cleanly instead of forcing 60Hz"
