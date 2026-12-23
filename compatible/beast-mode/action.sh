#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  sh "$MODDIR/uninstall.sh"
fi
