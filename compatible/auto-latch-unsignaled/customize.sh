#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Auto Latch Unsignaled v5.0 (Compat)"
print_msg "- Consolidated V2 & V5"
print_msg "- Removed su/0777, ad spam & temp script drops"
print_msg "- Run action.sh to toggle latch_unsignaled safely."
