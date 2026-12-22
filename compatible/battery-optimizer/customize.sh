#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

MODDIR=${0%/*}
[ -f "$MODDIR/mode.conf" ] || echo "balance" > "$MODDIR/mode.conf"

print_msg "Battery Optimizer v1.2 (Compat)"
print_msg "- Fixed inverted Balance/Aggressive choice & /data/adb path"
print_msg "- Run action.sh to toggle balance <-> aggressive."
