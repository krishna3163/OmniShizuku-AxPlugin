#!/system/bin/sh
MODDIR="${0%/*}"

print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "- Installing Buttery Battery (OmniShizuku compatible v2.0)"
print_msg "- Removed infinite Doze polling loop, unreachable tracing writes, and exho typo"
print_msg "- Safe mode: adaptive battery, app standby, and cached apps freezer"

chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle optimizations on/off."
