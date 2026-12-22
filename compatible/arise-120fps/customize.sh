#!/system/bin/sh
MODDIR="${MODPATH:-${0%/*}}"
MODEL="$(getprop ro.product.model 2>/dev/null)"
ANDROID="$(getprop ro.build.version.release 2>/dev/null)"
RAM_KB="$(awk '/MemTotal/ {print $2; exit}' /proc/meminfo 2>/dev/null)"
echo "[+] ARISE 120FPS installed for $MODEL (Android $ANDROID, ${RAM_KB:-0} KB RAM)"
echo "[+] Added missing uninstall.sh for clean rollback."
