#!/system/bin/sh
STATE_FILE="/data/local/tmp/zxreii_codm_90fps.state"
MODDIR="${0%/*}"
CURRENT="disabled"
[ -f "$STATE_FILE" ] && CURRENT="$(cat "$STATE_FILE" 2>/dev/null)"
if [ "$CURRENT" = "enabled" ]; then
  for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
    cmd game reset "$pkg" >/dev/null 2>&1 || true
    cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
  done
  echo "disabled" > "$STATE_FILE"
  echo "Zxreii CODM 90FPS: disabled."
else
  sh "$MODDIR/service.sh"
fi
