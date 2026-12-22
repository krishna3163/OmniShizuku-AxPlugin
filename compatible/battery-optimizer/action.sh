#!/system/bin/sh
MODDIR=${0%/*}
CUR="balance"
[ -f "$MODDIR/mode.conf" ] && CUR=$(cat "$MODDIR/mode.conf")

if [ "$CUR" = "balance" ]; then
  echo "aggressive" > "$MODDIR/mode.conf"
else
  echo "balance" > "$MODDIR/mode.conf"
fi
sh "$MODDIR/service.sh"
