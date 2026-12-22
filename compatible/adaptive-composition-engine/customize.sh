#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Adaptive-Composition-Engine v4 (Compat)"
print_msg "- Removed missing APK unzip, su/0777 & SD-card script drop"
print_msg "- Removed ad spam & added real rollback"
