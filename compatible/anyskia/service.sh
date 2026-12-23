#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

CUR=$(getprop debug.hwui.renderer 2>/dev/null)
[ -z "$CUR" ] && CUR="skiagl"
echo "[AnySkia] Active renderer: $CUR"
