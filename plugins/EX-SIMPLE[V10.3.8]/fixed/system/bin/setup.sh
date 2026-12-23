#!/system/bin/sh
exec 2>/dev/null
MODDIR="$(CDPATH= cd -- "${0%/*}/../.." 2>/dev/null && pwd)"
AXERONXBIN="${AXERONXBIN:-$MODDIR/system/bin}"

cmd notification post -t SETUP "" "Loading up ... || Pls wait..."
echo "[ Loading up ... ] [ Pls wait... ]"

sh "$AXERONXBIN/seup_log" &
sh "$AXERONXBIN/seup_activity_manager" &
sh "$AXERONXBIN/seup_wifi" &
sh "$AXERONXBIN/seup_other" &
wait

cmd notification post -t SETUP "" "Setup done"
echo "[ Setup done ]"
