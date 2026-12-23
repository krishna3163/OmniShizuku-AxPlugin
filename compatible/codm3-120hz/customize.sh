#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing CODM3 120Hz (OmniShizuku compatible v3.0)"
print_msg "- Consolidated CODM3_PAID-1 & CODM3_PAID; fixed com.garena.game.cod typo & broken setprop line"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle CODM performance profile."
