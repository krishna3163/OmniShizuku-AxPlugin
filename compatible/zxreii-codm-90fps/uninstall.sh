#!/system/bin/sh
STATE_FILE="/data/local/tmp/zxreii_codm_90fps.state"
for pkg in com.garena.game.codm com.activision.callofduty.shooter; do
  cmd game reset "$pkg" >/dev/null 2>&1 || true
  cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
done
rm -f "$STATE_FILE"
echo "Zxreii CODM 90FPS: uninstalled and restored."
