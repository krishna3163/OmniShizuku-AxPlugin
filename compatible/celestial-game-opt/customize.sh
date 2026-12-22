#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing Celestial-Game-Opt (OmniShizuku compatible v2.9)"
print_msg "- Consolidated v2.7/2.8/2.9; removed native binaries & broken uninstall.sh"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle safe ADPF & frame-rate hints."
