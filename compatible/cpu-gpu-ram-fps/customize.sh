#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing CPU-GPU-RAM-FPS (OmniShizuku compatible v1.0)"
print_msg "- Removed /sdcard log, root sysfs writes, and broken restart uninstall.sh"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle optimizations."
