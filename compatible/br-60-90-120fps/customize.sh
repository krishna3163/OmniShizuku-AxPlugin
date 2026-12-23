#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

MODDIR=${0%/*}
[ -f "$MODDIR/.fps_target" ] || echo "90" > "$MODDIR/.fps_target"

print_msg "BR-60-90-120FPS v1.0 (Compat)"
print_msg "- Fixed CRLF line endings & broken 'restart' uninstall.sh"
print_msg "- Run action.sh to cycle 60 -> 90 -> 120 Hz."
