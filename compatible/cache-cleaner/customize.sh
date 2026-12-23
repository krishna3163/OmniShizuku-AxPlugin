#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing Cache Cleaner (Safe OmniShizuku port v1.0)"
print_msg "- Removed /data/data/*/no_backup, app_webview wipes & safety_center/lock_settings resets"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Run Action to trim storage & caches safely."
