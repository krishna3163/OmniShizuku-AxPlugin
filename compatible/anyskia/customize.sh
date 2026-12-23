#!/system/bin/sh
print_msg() {
  if command -v ui_print >/dev/null 2>&1; then
    ui_print "$1"
  else
    echo "$1"
  fi
}

print_msg "Any Skia v1.3.1 (Compat)"
print_msg "- Fixed capital VersionCode -> versionCode=131"
print_msg "- Removed chmod -R 777 & destructive bye.sh crash loop"
print_msg "- Run action.sh to toggle skiagl <-> skiavk safely."
