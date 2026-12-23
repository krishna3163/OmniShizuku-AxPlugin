#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Bnoop Boost (Compat)"
print_msg "- Removed SQLite syncmode OFF & Wi-Fi suggestion wipe"
print_msg "- Removed thermal override & /sdcard/Btool writes"
print_msg "- Added real toggle & uninstall rollback."
