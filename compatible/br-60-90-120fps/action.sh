#!/system/bin/sh
MODDIR=${0%/*}
CUR=90
[ -f "$MODDIR/.fps_target" ] && CUR=$(cat "$MODDIR/.fps_target")

case "$CUR" in
  60) NEXT=90 ;;
  90) NEXT=120 ;;
  *) NEXT=60 ;;
esac

echo "$NEXT" > "$MODDIR/.fps_target"
sh "$MODDIR/service.sh"
