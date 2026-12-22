#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " ERISHIKIMAZ Game Booster v1.1"
print_msg "====================================="
print_msg "- Stripped invalid 'adb shell' prefixes & syntax errors"
print_msg "- Removed Samsung GOS/thermal disabling & Telegram auto-open"
print_msg "- Fixed animation scale (1.6x -> 0.5x) & added clean rollback"
