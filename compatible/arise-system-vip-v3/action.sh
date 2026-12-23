#!/system/bin/sh
# Non-interactive status/toggle for ARISE System VIP Engine v3.0
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  echo "[ARISE VIP V3] Re-enabled. Applying optimizations..."
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  echo "[ARISE VIP V3] Paused. Restoring defaults..."
  sh "$MODDIR/uninstall.sh"
fi
