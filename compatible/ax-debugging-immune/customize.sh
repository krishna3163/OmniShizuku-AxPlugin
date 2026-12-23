#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "====================================="
print_msg " Ax Debugging Immune v1.0 (Safe)"
print_msg "====================================="
print_msg "- Removed infinite loop & stop/start adbd kill"
print_msg "- Removed persist.adb.tcp.port=5555 exposure"
print_msg "- Removed persist.adb.notify=0 notification hiding"
print_msg "- Run action.sh to toggle Wireless Debugging safely."
