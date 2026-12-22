#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Beast Mode v1.0 (Safe Compat)"
print_msg "- Fixed versionCode (1.0 -> 1)"
print_msg "- Removed thermal disabling, overclock & cpu*/online=0 bug"
print_msg "- Run action.sh to toggle safely."
