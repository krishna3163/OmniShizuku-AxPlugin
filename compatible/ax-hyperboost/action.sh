#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/config"
CONF="$MODDIR/config/profile.conf"
CURRENT="balanced"
[ -f "$CONF" ] && CURRENT=$(awk -F= '/^current_profile=/ {print $2}' "$CONF")

case "$CURRENT" in
  battery) NEXT="balanced" ;;
  balanced) NEXT="gaming" ;;
  gaming) NEXT="extreme" ;;
  *) NEXT="battery" ;;
esac

echo "current_profile=$NEXT" > "$CONF"
sh "$MODDIR/service.sh"
echo "[AX HyperBoost] Switched profile: $CURRENT -> $NEXT"
