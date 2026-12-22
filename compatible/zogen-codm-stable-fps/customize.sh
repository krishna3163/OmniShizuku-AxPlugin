#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " ZOGEN CODM Stable FPS v2.0 (Compat)"
print_msg "====================================="
print_msg "- ASCII id & integer versionCode=2"
print_msg "- Fixed undefined \$CODM variable bug"
print_msg "- Removed ro./persist.hwui.renderer & root-only CPU online writes"
