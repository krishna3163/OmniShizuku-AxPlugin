#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "App Eraser v2.0 (Safe Scan Compat)"
print_msg "- Removed broken 4-byte .jpg banner"
print_msg "- Run action.sh to scan candidate packages (read-only)."
