#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Astrax Telemetry Lite v0.5.0-beta.3 (Compat)"
print_msg "- Fixed versionCode (05 -> 5) & removed sed placeholder typos"
print_msg "- Reduces adservices, ODP & activity_manager telemetry logging"
print_msg "- Run action.sh to toggle or uninstall.sh to restore."
