#!/system/bin/sh
exec 2>/dev/null
MODDIR="$(CDPATH= cd -- "${0%/*}/../.." 2>/dev/null && pwd)"
AXERONXBIN="${AXERONXBIN:-$MODDIR/system/bin}"

sh "$AXERONXBIN/re_cmd" &
sh "$AXERONXBIN/re_setprop" &
sh "$AXERONXBIN/re_settings" &
sh "$AXERONXBIN/re_service" &
wait
