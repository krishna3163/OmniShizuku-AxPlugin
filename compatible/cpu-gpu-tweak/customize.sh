#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing CPU-GPU Tweak (OmniShizuku compatible v4.0)"
print_msg "- Removed thermal override, deviceidle disable, perf_harden=0, logcat -c/-G & 4MB banner"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle performance hints."
