#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Battery & Performance v1.0 (Compat)"
print_msg "- Removed system-app appops stripping & Doze whitelist wipe"
print_msg "- Removed eval log.tag rewrite & bmgr disable"
print_msg "- Run action.sh to toggle safely."
