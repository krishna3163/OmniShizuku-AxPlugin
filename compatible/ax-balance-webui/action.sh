#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  echo "[AX Balance] Enabled."
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  echo "[AX Balance] Disabled. Restoring defaults..."
  sh "$MODDIR/uninstall.sh"
fi
