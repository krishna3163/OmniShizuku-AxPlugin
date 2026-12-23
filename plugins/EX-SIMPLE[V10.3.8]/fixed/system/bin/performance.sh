#!/system/bin/sh
exec 2>/dev/null
MODDIR="$(CDPATH= cd -- "${0%/*}/../.." 2>/dev/null && pwd)"
AXERONXBIN="${AXERONXBIN:-$MODDIR/system/bin}"
FG="$1"

cmd notification post -t GAME "" "Loading.... | $FG"
sh "$AXERONXBIN/perf_cmd" &
sh "$AXERONXBIN/perf_setprop" "$FG" &
sh "$AXERONXBIN/perf_settings" "$FG" &
sh "$AXERONXBIN/perf_other" "$FG" &
wait
cmd notification post -t GAME "" "$FG"
