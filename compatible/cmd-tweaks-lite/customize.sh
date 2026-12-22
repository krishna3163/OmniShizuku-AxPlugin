#!/system/bin/sh
MODDIR="${0%/*}"

print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "- Installing CMD-Tweaks Lite (OmniShizuku compatible v260303)"
print_msg "- Consolidated 8 CMDLite entries (250927 -> 260303)"
print_msg "- Removed hex-gzip eval, thermal/battery spoofing, Google perm revokes,"
print_msg "  /sdcard/Android/data deletions, device_config wipe, and infinite loop"
chmod 0755 "$MODDIR/service.sh" "$MODDIR/action.sh" "$MODDIR/uninstall.sh" 2>/dev/null || true
print_msg "- Done. Use Action to toggle Performance / Balanced mode."
