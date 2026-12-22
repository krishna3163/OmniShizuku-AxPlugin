#!/system/bin/sh
STATE_FILE="/data/local/tmp/zxreii_codm_90fps.state"
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  if cmd package path "$pkg" >/dev/null 2>&1; then
    cmd game set --mode 2 "$pkg" >/dev/null 2>&1 || true
    cmd device_config put game_overlay "$pkg" "mode=2,fps=90" >/dev/null 2>&1 || true
  fi
done
echo "enabled" > "$STATE_FILE"
echo "Zxreii CODM 90FPS: enabled."
