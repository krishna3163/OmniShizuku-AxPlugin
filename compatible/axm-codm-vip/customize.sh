#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " CODM Stable FPS VIP v5.0 (Compat)"
print_msg "====================================="
print_msg "- Fixed non-integer versionCode (V5 -> 5)"
print_msg "- Removed unsafe com.android.angle uninstall/clear bug"
print_msg "- Removed root-only /sys/devices/system/cpu/*/online writes"
print_msg "- Run action.sh to toggle or uninstall.sh to restore."
