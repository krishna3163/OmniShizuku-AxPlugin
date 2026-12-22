#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

MODDIR=${0%/*}
mkdir -p "$MODDIR/config"
[ -f "$MODDIR/config/profile.conf" ] || echo "current_profile=balanced" > "$MODDIR/config/profile.conf"

print_msg "====================================="
print_msg " AX HyperBoost v2.1 (Compat)"
print_msg "====================================="
print_msg "- Lightweight shell build (dropped 17MB PNGs & empty .so stubs)"
print_msg "- Fixed bare axengine PATH calls"
print_msg "- Removed chmod 777 & root-only sysfs/thermal writes"
print_msg "- Run action.sh to cycle battery/balanced/gaming/extreme."
