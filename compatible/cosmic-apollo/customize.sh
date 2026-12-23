#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing COSMIC Apollo (OmniShizuku compatible v1.4.7)"
print_msg "- Consolidated 1.4.7 Apollo & Beta; removed Google/system perm revokes & asset mv"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle ADPF/graphics gaming hints."
