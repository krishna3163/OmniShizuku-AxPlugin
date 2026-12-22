#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing Celestial-Flinger-Flux (OmniShizuku compatible v2.2)"
print_msg "- Removed native CFX32/64 binaries, root post-fs-data resetprop & logcat -G/-c"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to inspect SurfaceFlinger frame stats."
