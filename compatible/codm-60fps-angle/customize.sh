#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing CODM 60FPS ANGLE (OmniShizuku compatible v3.0)"
print_msg "- Fixed stray schedule) syntax error; removed GPU spoof & single_buffer=1"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle ANGLE 60FPS mode."
