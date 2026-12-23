#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  echo "[ZOGEN Blood Strike] Enabled."
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  echo "[ZOGEN Blood Strike] Disabled. Restoring defaults..."
  sh "$MODDIR/uninstall.sh"
fi
