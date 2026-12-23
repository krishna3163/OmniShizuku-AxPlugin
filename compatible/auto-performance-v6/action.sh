#!/system/bin/sh
# Non-interactive toggle for Auto Performance v6.4.0 (replaces getevent volume-key selector)
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"

if [ -f "$FLAG" ]; then
  rm -f "$FLAG"
  echo "[AutoPerf v6.4] Enabled. Applying safe profile..."
  sh "$MODDIR/service.sh"
else
  touch "$FLAG"
  echo "[AutoPerf v6.4] Disabled. Restoring defaults..."
  sh "$MODDIR/uninstall.sh"
fi
