#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  echo "[ZOGEN CODM] Enabled."
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  echo "[ZOGEN CODM] Disabled. Restoring defaults..."
  sh "$MODDIR/uninstall.sh"
fi
