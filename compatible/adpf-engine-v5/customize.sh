#!/system/bin/sh
MODDIR="${MODPATH:-${0%/*}}"
ui_print() { echo "$@"; }

ui_print "[+] ADPF Engine V5 installed (OmniShizuku-compatible)."
ui_print "[+] Removed auto-open YouTube link and added safe reset on uninstall."
