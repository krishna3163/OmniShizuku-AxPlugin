#!/system/bin/sh
MODDIR="${0%/*}"
print_msg() { command -v ui_print >/dev/null 2>&1 && ui_print "$1" || echo "$1"; }
print_msg "- Installing Zxreii CODM 90FPS (OmniShizuku compatible v1.0)"
print_msg "- Fixed invalid 4-arg device_config syntax & removed placebo debug.vulkan/gpu props"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle 90FPS overlay."
