#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "AX Balance WebUI v7.0 (OmniShizuku Compat)"
print_msg "- Removed broken 4-byte .jpg banner"
print_msg "- Added safe cached-apps-freezer / adaptive-battery toggle"
print_msg "- Run action.sh to toggle or uninstall.sh to restore defaults."
