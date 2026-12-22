#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Akuri Booster v1.0 (Compat)"
print_msg "- Fixed ID spaces, syntax errors & invalid system.prop"
print_msg "- Removed infinite loop, undefined \$app & thermal override"
