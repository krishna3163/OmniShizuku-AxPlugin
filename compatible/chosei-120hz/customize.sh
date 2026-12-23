#!/system/bin/sh
# 120Hz Game Changer (Xylo) - OmniShizuku Compatible Unobfuscated Installer

MODDIR="${MODPATH:-${0%/*}}"
ui_print() { echo "$@"; }

device="$(getprop ro.product.manufacturer 2>/dev/null)"
model="$(getprop ro.product.model 2>/dev/null)"
[ -z "$device" ] || [ "$device" = "unknown" ] && device="$(getprop ro.product.brand 2>/dev/null)"
[ -z "$device" ] || [ "$device" = "unknown" ] && device="Android"

ui_print "[+] Installing 120Hz Game Changer for $device $model"
echo "active=1" > /data/local/tmp/game_changer_state.txt 2>/dev/null
ui_print "[+] Done. Use Action to toggle 120Hz/60Hz mode."
