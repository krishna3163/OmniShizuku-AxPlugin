#!/system/bin/sh
# One-shot Wireless Debugging enable (no TCP 5555, no adbd restart)
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

settings put global adb_enabled 1 2>/dev/null
settings put global adb_wifi_enabled 1 2>/dev/null
echo "[AXDBI] Wireless Debugging enabled safely."
